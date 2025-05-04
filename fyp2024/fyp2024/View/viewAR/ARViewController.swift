//
//  ARViewController.swift
//  3DSCN
//
//  Created by HwH on 1/17/25.
//

import UIKit
import ARKit

class ARViewController: UIViewController, ARSCNViewDelegate {
    var sceneView: ARSCNView!
    var objectSize = 0.01;
    var objectName = "";
    var modelID = "";
    var hotSpotName = "";
    var locManager = controllerLocation()
    
    
    // Store a reference to the last added object
    var lastAddedObject: SCNNode?
    
    //For call in viewDownload3dObj
    init(objectName: String) {
        self.objectName = objectName
        super.init(nibName: nil, bundle: nil)
    }
        
    required init?(coder aDecoder: NSCoder) {
        self.objectName = ""
        super.init(coder: aDecoder)
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Initialize and configure the ARSCNView
        sceneView = ARSCNView(frame: self.view.frame)
        self.view.addSubview(sceneView)
        sceneView.preferredFramesPerSecond = 30 // Reduce from default 60 FPS
        sceneView.antialiasingMode = .none // Disable antialiasing
        
        // Set the view's delegate
        sceneView.delegate = self
        
        // Create a new scene
        let scene = SCNScene()
        sceneView.scene = scene
        
        // Run the AR session
        let configuration = ARWorldTrackingConfiguration()
        sceneView.session.run(configuration)
        
        // Add tap gesture recognizer
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(handleTap(_:)))
        sceneView.addGestureRecognizer(tapGesture)

        // Add long press gesture recognizer
        let longPressGesture = UILongPressGestureRecognizer(target: self, action: #selector(handleLongPress(_:)))
        sceneView.addGestureRecognizer(longPressGesture)
    }
    
    @objc func handleTap(_ gestureRecognize: UIGestureRecognizer) {
        let location = gestureRecognize.location(in: sceneView)
        
        // Perform hit test to find if we tapped on a feature point
        let hitTestResults = sceneView.hitTest(location, types: [.featurePoint])
        
        guard let hitResult = hitTestResults.first else { return }
        
        // Get the position of the hit point
        let hitTransform = hitResult.worldTransform
        let position = SCNVector3(hitTransform.columns.3.x, hitTransform.columns.3.y, hitTransform.columns.3.z)
        
        // Create and add a 3D object at the tapped position
        createObject(at: position)
    }
    
    @objc func handleLongPress(_ gestureRecognize: UILongPressGestureRecognizer) {
        if gestureRecognize.state == .began {
            let location = gestureRecognize.location(in: sceneView)
            let hitTestResults = sceneView.hitTest(location, options: nil)
            
            // Check if we tapped on a node
            if let hitResult = hitTestResults.first {
                // Find the top-level node of the model
                var targetNode: SCNNode? = hitResult.node
                while let node = targetNode, node.parent != sceneView.scene.rootNode {
                    targetNode = node.parent
                }
                
                // Remove the top-level node (the entire model)
                if let nodeToRemove = targetNode {
                    nodeToRemove.removeFromParentNode()
                    
                    // Clear lastAddedObject if it was the removed node
                    if nodeToRemove == lastAddedObject {
                        lastAddedObject = nil
                    }
                }
            }
        }
    }
    
    func createObject(at position: SCNVector3) {
        // Load the scene using the file URL from Documents directory
        guard let documentsDirectory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first else {
            print("Unable to access documents directory")
            return
        }
        
        let fileURL = documentsDirectory
            .appendingPathComponent("model")
            .appendingPathComponent(objectName)
        
        guard FileManager.default.fileExists(atPath: fileURL.path) else {
            print("File doesn't exist at: \(fileURL.path)")
            return
        }
        
        guard let objectScene = try? SCNScene(url: fileURL, options: nil) else {
            print("Failed to load scene from: \(fileURL.path)")
            return
        }
        
        // Clone the root node
        let objectNode = objectScene.rootNode.clone()
        
        // Configure the node
        objectNode.position = position
        objectNode.scale = SCNVector3(objectSize, objectSize, objectSize)
        
        // Add to scene
        sceneView.scene.rootNode.addChildNode(objectNode)
        
        // Store reference
        lastAddedObject = objectNode
        
        print("Object created successfully at position: \(position)")
    }
    
    //Set the model name
    func setObjectName(objectName: String){
        self.objectName = objectName
    }
    
    //Method to change object size
    func updateObjectSize(objectSize: Double) {
        self.objectSize = objectSize
    }
    
    //Set modelID
    func setModelId(modelID: String){
        self.modelID = modelID
    }
    
    func setLocManager(locManager:controllerLocation){
        self.locManager = locManager
    }
    
    //Capture and save the img
    func capScreen(){
        flashAnimation()
        
        //Get hotspot latitude, longitude and scoperadius
        let (latitude, longitude, scopeRadius, name) = locManager.getHotSpotCoords(modelID: modelID)
        self.hotSpotName = name

        //If in scope store img to file and store the locaiton.
        if(locManager.isPointInCircularScope(centerLatitude: latitude, centerLongitude: longitude, radiusInMeters: scopeRadius)){
            if(storeRecord()){
                print("Captured! In scope")
            }
        } else {
            UIImageWriteToSavedPhotosAlbum(sceneView.snapshot(), nil, nil, nil)
            print("Captured! Not in scope")
        }
    }
    
    //Flash amination when capture
    func flashAnimation() {
        let flashView = UIView(frame: self.view.bounds)
        flashView.backgroundColor = UIColor.black.withAlphaComponent(0.7)
        flashView.alpha = 0
        self.view.addSubview(flashView)

        UIView.animate(withDuration: 0.1,
                animations: {
                    flashView.alpha = 1
                },
                       completion: { _ in
            UIView.animate(withDuration: 0.1,
                           animations: {
                flashView.alpha = 0
            },
                           completion: { _ in
                flashView.removeFromSuperview()
            })
        })
    }
    
    
    
    func storeRecord() -> Bool{
        var stored = false
        guard let documentsDirectory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first else {
            return stored
        }
        
        //Open FS -> document
        let modelFolderURL = documentsDirectory.appendingPathComponent("records")
        // Create directories if they don't exist
        do {
            if !FileManager.default.fileExists(atPath: modelFolderURL.path) {
                //Create folder ../records
                try FileManager.default.createDirectory(at: modelFolderURL, withIntermediateDirectories: true)
                print("Folders created successfully (ARViewController: records)")
            }
                // Create date formatter for DDMMYYHHMMSS format
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "ddMMyyhhmmss"
            
            let currentDate = Date()
            let dateString = dateFormatter.string(from: currentDate)
            let folderName = "\(dateString)"
            let newFolderURL = modelFolderURL.appendingPathComponent(folderName)
                        
            try FileManager.default.createDirectory(at: newFolderURL, withIntermediateDirectories: true)
            
            let snapshot = sceneView.snapshot()
            UIImageWriteToSavedPhotosAlbum(snapshot, nil, nil, nil)
                    
            //Save snapshot to the timestamped folder
            let imageFileName = "IMG.png"
            let imageFileURL = newFolderURL.appendingPathComponent(imageFileName)
                    
            if let imageData = snapshot.pngData() {
                try imageData.write(to: imageFileURL)
                print("Snapshot saved successfully")
                stored = true
            } else {
                print("Failed to convert snapshot to PNG data")
            }

            // Create and save JSON file with visit info
            let coords = locManager.getCoordinates()
            let visitInfo = [
                "latitude": coords.latitude,
                "longitude": coords.longitude,
                "name": hotSpotName,
                "timestamp": dateString
            ] as [String: Any]
                    
            let jsonFileName = "visitInfo.json"
            let jsonFileURL = newFolderURL.appendingPathComponent(jsonFileName)
                
            let jsonData = try JSONSerialization.data(withJSONObject: visitInfo, options: .prettyPrinted)
            try jsonData.write(to: jsonFileURL)
            
            print("Timestamped folder created successfully at: \(newFolderURL.path)")
            stored = true
        } catch {
            print("Error creating folders: \(error.localizedDescription) (ARViewController: records)")
            return stored
        }
        return stored
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
        // Pause the view's session
        sceneView.session.pause()
    }
}

extension ARViewController {
    func terminateARSession() {
        // Pause the AR session
        sceneView.session.pause()
        
        // Remove all nodes from the scene
        sceneView.scene.rootNode.enumerateChildNodes { (node, _) in
            node.removeFromParentNode()
        }
        
        // Clear the last added object reference
        lastAddedObject = nil
        
        // Optionally, remove the sceneView from the view hierarchy
        sceneView.removeFromSuperview()
    }
}



//
//  ViewController.swift
//  VPStest
//
//  Created by HwH on 2/20/25.
//

import ARCore
import ARKit
import CoreGraphics
import CoreLocation
import Foundation
import RealityKit
import simd
import UIKit

class ViewController: UIViewController, GARSessionDelegate, CLLocationManagerDelegate {
    var garSession: GARSession!
    let locationManager = CLLocationManager()
    var currentLocation: CLLocation?
    var arSession = ARSession()
    
    private lazy var sceneView: ARSCNView = {
        let view = ARSCNView(frame: .zero)
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private lazy var statusLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textColor = .white
        label.backgroundColor = UIColor.black.withAlphaComponent(0.7)
        label.textAlignment = .center
        label.layer.cornerRadius = 8
        label.clipsToBounds = true
       // label.padding = UIEdgeInsets(top: 8, left: 12, bottom: 8, right: 12)
        return label
    }()
    
    private lazy var placeObjectButton: UIButton = {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Place Object", for: .normal)
        button.backgroundColor = .systemBlue
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 25
        button.addTarget(self, action: #selector(placeObjectTapped), for: .touchUpInside)
        return button
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupAR()
        setupLocation()
    }
    
    private func setupUI() {
        view.addSubview(sceneView)
        view.addSubview(statusLabel)
        view.addSubview(placeObjectButton)
        
        NSLayoutConstraint.activate([
            sceneView.topAnchor.constraint(equalTo: view.topAnchor),
            sceneView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            sceneView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            sceneView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            statusLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            statusLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            statusLabel.widthAnchor.constraint(lessThanOrEqualTo: view.widthAnchor, constant: -40),
            
            placeObjectButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20),
            placeObjectButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            placeObjectButton.widthAnchor.constraint(equalToConstant: 150),
            placeObjectButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
    
    private func setupAR() {
        sceneView.session = arSession
        
        do {
            garSession = try GARSession(apiKey: "YOUR_API_KEY", bundleIdentifier: nil)
            garSession.delegate = self
            updateStatus("AR Session initialized")
        } catch {
            updateStatus("Error initializing AR: \(error.localizedDescription)")
        }
        
        let configuration = ARGeoTrackingConfiguration()
        configuration.planeDetection = [.horizontal]
        arSession.run(configuration)
    }
    
    private func setupLocation() {
        locationManager.delegate = self
        locationManager.desiredAccuracy = kCLLocationAccuracyBest
        locationManager.requestWhenInUseAuthorization()
        
        if CLLocationManager.locationServicesEnabled() {
            locationManager.startUpdatingLocation()
            updateStatus("Location services started")
        } else {
            updateStatus("Location services disabled")
        }
    }
    
    @objc private func placeObjectTapped() {
        placeGeospatialAnchor()
        updateStatus("Placing object at current location")
    }
    
    private func updateStatus(_ message: String) {
        DispatchQueue.main.async {
            self.statusLabel.text = message
        }
    }
    
    // Location delegate method
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let location = locations.last else { return }
        currentLocation = location
        updateStatus("Location updated: \(String(format: "%.6f", location.coordinate.latitude)), \(String(format: "%.6f", location.coordinate.longitude))")
    }
    
    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        updateStatus("Location error: \(error.localizedDescription)")
    }
    
    // Existing methods...
    func placeGeospatialAnchor() {
        guard let location = currentLocation else {
            updateStatus("No location available")
            return
        }
        
        let geoAnchor = ARGeoAnchor(
            coordinate: location.coordinate,
            altitude: location.altitude
        )
        arSession.add(anchor: geoAnchor)
        updateStatus("Anchor placed at current location")
    }

    func session(_ session: GARSession, didAdd anchors: [GARAnchor]) {
        for anchor in anchors {
            guard let modelScene = SCNScene(named: "model.scn"),
                  let modelNode = modelScene.rootNode.childNodes.first else {
                updateStatus("Failed to load 3D model")
                return
            }
            
            modelNode.simdTransform = anchor.transform
            
            if let sceneView = self.view as? ARSCNView {
                sceneView.scene.rootNode.addChildNode(modelNode)
                updateStatus("3D model added to scene")
            }
        }
    }
    
    // Add new ARSCNViewDelegate method
        func renderer(_ renderer: SCNSceneRenderer, nodeFor anchor: ARAnchor) -> SCNNode? {
            // Handle geo anchors
            if let geoAnchor = anchor as? ARGeoAnchor {
                let node = createGeoAnchorNode(anchor: geoAnchor)
                return node
            }
            return nil
        }
}

// Extension for label padding


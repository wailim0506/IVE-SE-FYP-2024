//
//  ARContentView.swift
//  3DSCN
//
//  Created by HwH on 1/17/25.
//

import SwiftUI
import ARKit

struct ARContentView: UIViewControllerRepresentable {
    @State private var arViewController = ARViewController(objectName:"null")
    var locManager: controllerLocation
    
    init(arViewController: ARViewController = ARViewController(objectName:"null"), locManager: controllerLocation) {
        self.arViewController = arViewController
        self.locManager = locManager
        arViewController.setLocManager(locManager: locManager)
    }
        
    init(arViewController: ARViewController = ARViewController(objectName:"null")) {
        self.arViewController = arViewController
        self.locManager = controllerLocation()
    }
    
    func makeUIViewController(context: Context) -> ARViewController {
        return arViewController
    }
    
    //Capture the img
    func capScreen(){
        arViewController.capScreen()
    }
    
    //Set the Object size
    func setSize(size: Double){
        arViewController.updateObjectSize(objectSize: size)
    }
    
    //Set the model name
    func setObject(name: String){
        arViewController.setObjectName(objectName: name)
    }
    
    //Set model ID
    func setModelID(mId: String){
        arViewController.setModelId(modelID: mId)
    }

    func updateUIViewController(_ uiViewController: ARViewController, context: Context) {
            // No updates needed for now
    }
    
    func terminateARSession() {
            arViewController.terminateARSession()
        }
}

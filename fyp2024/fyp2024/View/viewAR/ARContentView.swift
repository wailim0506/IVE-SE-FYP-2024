//
//  ARContentView.swift
//  3DSCN
//
//  Created by HwH on 1/17/25.
//

import SwiftUI
import ARKit

struct ARContentView: UIViewControllerRepresentable {
    @State private var arViewController = ARViewController()
    
    func makeUIViewController(context: Context) -> ARViewController {
            return arViewController
    }
    
    //Capture the img
    func capScreen(){
        arViewController.capScreen()
    }
    
    func setSize(size: Double){
        arViewController.updateObjectSize(size: size)
    }

    func updateUIViewController(_ uiViewController: ARViewController, context: Context) {
            // No updates needed for now
    }
}

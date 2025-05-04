//
//  swiftUIViews.swift
//
//  Created by Delta Lamda on 03/05/2025.
//
import SwiftUI
import UIKit

struct ViewAdaptStoryBStartMap: UIViewControllerRepresentable {
    typealias UIViewControllerType = UIViewController
    
    func makeUIViewController(context: Context) -> UIViewController {
        let storyboardStartMap = UIStoryboard(name: "Start", bundle: Bundle.main)
        let controller = storyboardStartMap.instantiateViewController(withIdentifier: "StartViewController") as! StartViewController
        
        return controller
    }
    
    func updateUIViewController(_ uiViewController: UIViewController, context: Context) {
        // Updates will be handled by the UIKit controller
    }
}


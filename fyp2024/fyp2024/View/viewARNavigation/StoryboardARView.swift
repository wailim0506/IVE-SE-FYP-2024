//
//  viewARNavigationWrapper.swift
//  fyp2024
//
//  Created by Delta Lamda on 5/5/2025.
//

import SwiftUI
import UIKit
import MapKit
import CoreLocation

struct StoryboardARView: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> UIViewController {
        // Load the Start.storyboard directly
        let storyboard = UIStoryboard(name: "Start", bundle: nil)
        guard let startViewController = storyboard.instantiateViewController(withIdentifier: "StartViewController") as? StartViewController else {
            print("Failed to instantiate StartViewController")
            return UIViewController()
        }
        
        // Create and set the delegate that will properly navigate between storyboards
        startViewController.delegate = context.coordinator
        print("StartViewController loaded with delegate: \(startViewController.delegate != nil)")
        
        return startViewController
    }
    
    func updateUIViewController(_ uiViewController: UIViewController, context: Context) {
        // Ensure delegate is still connected if somehow lost
        if let startVC = uiViewController as? StartViewController, startVC.delegate == nil {
            startVC.delegate = context.coordinator
            print("Re-connected delegate to StartViewController")
        }
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator()
    }
    
    // Coordinator class that implements StartViewControllerDelegate
    class Coordinator: NSObject, StartViewControllerDelegate {
        func startNavigation(tapped: Bool) {
            print("startNavigation(tapped:) called - nothing to do")
        }
        
        func startNavigation(with route: [POIAnnotation], for destination: CLLocation, and legs: [[CLLocationCoordinate2D]], and steps: [MKRoute.Step]) {
            print("Coordinator: Navigation starting with \(steps.count) steps")
            
            // Create location data
            let locationData = LocationData(
                destinationLocation: destination,
                annotations: route,
                legs: legs,
                steps: steps
            )
            
            // Load Navigation storyboard and view controller
            let storyboard = UIStoryboard(name: "Navigation", bundle: nil)
            guard let viewController = storyboard.instantiateViewController(withIdentifier: "ViewController") as? ViewController else {
                print("Failed to instantiate ViewController from Navigation.storyboard")
                return
            }
            
            // Set location data
            viewController.locationData = locationData
            
            // Present the Navigation ViewController
            viewController.modalPresentationStyle = .fullScreen
            
            // Find the current presenting view controller to present from
            if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
               let window = windowScene.windows.first,
               var topController = window.rootViewController {
                
                // Find the top-most presented controller
                while let presentedController = topController.presentedViewController {
                    topController = presentedController
                }
                
                print("Presenting Navigation ViewController from \(type(of: topController))")
                topController.present(viewController, animated: true)
            }
        }
    }
}

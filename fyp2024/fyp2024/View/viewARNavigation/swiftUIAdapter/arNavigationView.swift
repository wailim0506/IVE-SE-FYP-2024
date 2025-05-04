//
//  arNavigationView.swift
//  fyp2024
//
//  Created by Delta Lamda on 5/5/2025.
//

import SwiftUI
import UIKit
import MapKit
import CoreLocation

struct arNavigationView: View {
    @State private var coordinator = SwiftUICoordinator()

    var body: some View {
        ZStack {
            coordinator.currentView
        }
        .onAppear {
            print("ARNavigationView appeared")
        }
    }
}

// Class to load storyboard controllers and handle transitions
class StoryboardLoader {
    static func loadStartViewController(coordinator: SwiftUICoordinator) -> UIViewController {
        let storyboard = UIStoryboard(name: "Start", bundle: nil)
        guard let startViewController = storyboard.instantiateViewController(withIdentifier: "StartViewController") as? StartViewController else {
            print("Failed to instantiate StartViewController")
            return UIViewController()
        }
        
        startViewController.delegate = StartViewControllerDelegateImplementation(coordinator: coordinator)
        return startViewController
    }
}

// Delegate implementation to handle navigation between screens
class StartViewControllerDelegateImplementation: NSObject, StartViewControllerDelegate {
    private weak var coordinator: SwiftUICoordinator?
    
    init(coordinator: SwiftUICoordinator) {
        self.coordinator = coordinator
        super.init()
    }
    
    func startNavigation(tapped: Bool) {
        print("startNavigation(tapped:) called")
    }
    
    func startNavigation(with route: [POIAnnotation], for destination: CLLocation, and legs: [[CLLocationCoordinate2D]], and steps: [MKRoute.Step]) {
        print("startNavigation(with:for:and:and:) called - proceeding to AR view")
        
        let locationData = LocationData(
            destinationLocation: destination, 
            annotations: route, 
            legs: legs, 
            steps: steps
        )
        
        // Tell coordinator to navigate to AR view with this data
        coordinator?.navigateToARView(with: locationData)
    }
}

// SwiftUI wrapper for StartViewController
struct ViewAdaptStoryBStart: UIViewControllerRepresentable {
    var coordinator: SwiftUICoordinator
    
    func makeUIViewController(context: Context) -> UIViewController {
        return StoryboardLoader.loadStartViewController(coordinator: coordinator)
    }
    
    func updateUIViewController(_ uiViewController: UIViewController, context: Context) {}
}

// SwiftUI wrapper for NavigationViewController
struct ViewAdaptStoryBNavigation: UIViewControllerRepresentable {
    var locationData: LocationData
    
    func makeUIViewController(context: Context) -> UIViewController {
        let storyboard = UIStoryboard(name: "Navigation", bundle: nil)
        guard let viewController = storyboard.instantiateViewController(withIdentifier: "ViewController") as? ViewController else {
            print("Failed to instantiate ViewController from Navigation.storyboard")
            return UIViewController()
        }
        
        viewController.locationData = locationData
        print("Navigation ViewController created with \(locationData.steps.count) steps")
        
        return viewController
    }
    
    func updateUIViewController(_ uiViewController: UIViewController, context: Context) {}
}

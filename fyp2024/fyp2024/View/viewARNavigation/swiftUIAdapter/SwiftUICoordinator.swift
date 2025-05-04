//
//  SwiftUICoordinator.swift
//
//  Created by Delta Lamda on 03/05/2025.
//

import SwiftUI
import MapKit
import CoreLocation

class SwiftUICoordinator: ObservableObject {
    @Published var currentView: AnyView = AnyView(EmptyView())
    @Published var locationData: LocationData?
    
    init() {
        // Start with the map selection view
        currentView = AnyView(ViewAdaptStoryBStart(coordinator: self))
    }
    
    func navigateToARView(with locationData: LocationData) {
        print("SwiftUICoordinator: Navigating to AR view with \(locationData.steps.count) steps")
        self.locationData = locationData
        withAnimation {
            currentView = AnyView(ViewAdaptStoryBNavigation(locationData: locationData))
        }
    }
    
    func returnToMapView() {
        withAnimation {
            currentView = AnyView(ViewAdaptStoryBStart(coordinator: self))
        }
    }
}

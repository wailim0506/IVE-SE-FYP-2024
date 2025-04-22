//
//  mapTesting.swift
//  fyp2024
//
//  Created by Delta Lamda on 24/3/2025.
//

import SwiftUI
import UIKit
import GoogleMaps
import CoreLocation

struct MapViewWrapperHotSpot: UIViewRepresentable {
    var hotspots: [HotSpot] = []
    var errorMessage: String? = nil
    
    // Coordinator class to manage data loading and handle delegate callbacks
    class Coordinator: NSObject {
        var parent: MapViewWrapperHotSpot
        var dataLoaded = false
        
        init(_ parent: MapViewWrapperHotSpot) {
            self.parent = parent
        }
        
        func loadHotspots(mapView: GMSMapView) {
            if dataLoaded { return }
            
            controllerGetHotspot.fetchData { result in
                DispatchQueue.main.async {
                    switch result {
                    case .success(let hotspots):
                        self.dataLoaded = true
                        
                        // Clear any existing markers
                        mapView.clear()
                        
                        // Add the default Shatin marker
                        self.addMarker(
                            to: mapView, 
                            lat: 22.3906501, 
                            long: 114.1954869, 
                            title: "ShatinIve", 
                            snippet: "Test Location"
                        )
                        
                        // Add markers for all hotspots
                        for hotspot in hotspots {
                            if let lat = Double(hotspot.latitude), 
                               let long = Double(hotspot.longitude) {
                                self.addMarker(
                                    to: mapView, 
                                    lat: lat, 
                                    long: long, 
                                    title: hotspot.name, 
                                    snippet: hotspot.description.prefix(50) + "..."
                                )
                            }
                        }
                        
                        // Adjust camera to show all markers if needed
                        if let firstHotspot = hotspots.first,
                           let lat = Double(firstHotspot.latitude),
                           let long = Double(firstHotspot.longitude) {
                            mapView.animate(toLocation: CLLocationCoordinate2D(latitude: lat, longitude: long))
                        }
                    case .failure(let error):
                        print("Error loading hotspots: \(error.localizedDescription)")
                    }
                }
            }
        }
        
        // Simple function to add a marker at specified coordinates
        func addMarker(to mapView: GMSMapView, lat: Double, long: Double, title: String? = nil, snippet: String? = nil) {
            let marker = GMSMarker()
            marker.position = CLLocationCoordinate2D(latitude: lat, longitude: long)
            marker.title = title
            marker.snippet = snippet
            marker.icon = GMSMarker.markerImage(with: .red)
            marker.map = mapView
        }
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    func makeUIView(context: Context) -> GMSMapView {
        let camera = GMSCameraPosition.camera(withLatitude: 22.3, longitude: 114.2, zoom: 11)
        let mapView = GMSMapView(frame: .zero, camera: camera)
        mapView.delegate = context.coordinator as? GMSMapViewDelegate
        
        // Add one initial marker
        context.coordinator.addMarker(
            to: mapView, 
            lat: 22.3906501,
            long: 114.1954869,
            title: "ShatinIve",
            snippet: "Test Location"
        )
        
        return mapView
    }

    func updateUIView(_ uiView: GMSMapView, context: Context) {
        // Load data only once using coordinator
        context.coordinator.loadHotspots(mapView: uiView)
        
        // If we have pre-loaded hotspots, display them
        if !hotspots.isEmpty {
            uiView.clear()
            
            // Add the default marker
            context.coordinator.addMarker(
                to: uiView, 
                lat: 22.3906501, 
                long: 114.1954869, 
                title: "ShatinIve", 
                snippet: "Test Location"
            )
            
            // Add markers for all hotspots
            for hotspot in hotspots {
                if let lat = Double(hotspot.latitude), 
                   let long = Double(hotspot.longitude) {
                    context.coordinator.addMarker(
                        to: uiView, 
                        lat: lat, 
                        long: long, 
                        title: hotspot.name, 
                        snippet: hotspot.description.prefix(50) + "..."
                    )
                }
            }
        }
    }
}

// A wrapper view to handle the data loading and error states
struct HotspotMapView: View {
    @State private var hotspots: [HotSpot] = []
    @State private var errorMessage: String? = nil
    @State private var isLoading = true
    
    var body: some View {
        ZStack {
            MapViewWrapperHotSpot(hotspots: hotspots, errorMessage: errorMessage)
//                .edgesIgnoringSafeArea(.all)
            
            if isLoading {
                ProgressView("Loading hotspots...")
                    .padding()
                    .background(Color.white.opacity(0.8))
                    .cornerRadius(10)
            }
            
            if let error = errorMessage {
                VStack {
                    Text("Error")
                        .font(.headline)
                    Text(error)
                        .font(.subheadline)
                    HStack{
                        Button("Try Again") {
                        loadData()
                    }
                    .padding()
                    Button("Discard") {
                        
                    }
                    .padding()
                    }
                }
                .padding()
                .background(Color.white.opacity(0.9))
                .cornerRadius(10)
                .shadow(radius: 5)
            }
        }
        .onAppear {
            loadData()
        }
    }
    
    private func loadData() {
        isLoading = true
        errorMessage = nil
        
        controllerGetHotspot.fetchData { result in
            DispatchQueue.main.async {
                isLoading = false
                switch result {
                case .success(let data):
                    self.hotspots = data
                case .failure(let error):
                    self.errorMessage = error.localizedDescription
                }
            }
        }
    }
}

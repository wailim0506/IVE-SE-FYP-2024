//
//  ViewRouteBusStop.swift
//  forTesting
//
//  Created by Delta Lamda on 19/3/2025.
//

import SwiftUI
import UIKit
import GoogleMaps
import CoreLocation

struct ViewRouteBusStopList: View {
    @State private var routeStops: [routeStop] = []
    @State private var error: Error?
    @State private var mapMarkers: [MapMarker] = []
    @State private var newLatitude: String = ""
    @State private var newLongitude: String = ""
    @State private var showingAddMarkerForm = false
    
    var route: String
    var bound: String
    var serviceType: String
    var dest : String
    
    var body: some View {
        VStack {
            MapViewWrapper(markers: mapMarkers)
                .frame(height:300)
            
//            Button("Add Marker") {
//                showingAddMarkerForm.toggle()
//            }
//            .padding(.vertical, 8)
//            .sheet(isPresented: $showingAddMarkerForm) {
//                VStack(spacing: 20) {
//                    Text("Add New Marker").font(.headline)
//                    
//                    TextField("Latitude", text: $newLatitude)
//                        .keyboardType(.decimalPad)
//                        .textFieldStyle(RoundedBorderTextFieldStyle())
//                        .padding(.horizontal)
//                    
//                    TextField("Longitude", text: $newLongitude)
//                        .keyboardType(.decimalPad)
//                        .textFieldStyle(RoundedBorderTextFieldStyle())
//                        .padding(.horizontal)
//                    
//                    Button("Add") {
//                        if let lat = Double(newLatitude), let long = Double(newLongitude) {
//                            let newMarker = MapMarker(
//                                latitude: lat,
//                                longitude: long,
//                                title: "Custom Marker",
//                                snippet: "Lat: \(lat), Long: \(long)"
//                            )
//                            mapMarkers.append(newMarker)
//                            newLatitude = ""
//                            newLongitude = ""
//                            showingAddMarkerForm = false
//                        }
//                    }
//                    .disabled(Double(newLatitude) == nil || Double(newLongitude) == nil)
//                    .padding()
//                    
//                    Button("Cancel") {
//                        showingAddMarkerForm = false
//                    }
//                    .padding()
//                }
//                .padding()
//            }
            
            ScrollView(.vertical, showsIndicators: false) {
                VStack {
                    if let error = error {
                        Text("Error: \(error.localizedDescription)")
                    } else {
                        VStack {
                            ForEach(routeStops) { item in

                                viewBusEta(no: item.seq, busStop: item.stop, route: item.route, serviceType: item.serviceType, bound: item.bound) // Replace
                            }
                        }
                    }
                }
                .task {
                    
                    controllerGetBusInfo.fetchRouteBusStopID(route: route, bound: bound, serviceType: serviceType) { result in
                        switch result {
                        case .success(let data):
                            self.routeStops = data
                        case .failure(let error):
                            self.error = error
                        }
                    }

                    
                }
            }
        }
        .navigationTitle("\(route)  \(dest)")
    }
}
//struct MapViewWrapperBusStop: UIViewRepresentable {
//    var busStops: [busStop] = []
//    var errorMessage: String? = nil
//    
//    // Coordinator class to manage data loading and handle delegate callbacks
//    class Coordinator: NSObject {
//        var parent: MapViewWrapperBusStop
//        var dataLoaded = false
//        
//        init(_ parent: MapViewWrapperBusStop) {
//            self.parent = parent
//        }
//        
//        func loadBosStop(mapView: GMSMapView) {
//            if dataLoaded { return }
//            mapView.clear()
//            ForEach(routeStops){
//                controllerGetBusInfo.fetchBusTopInfo(stopID:) { result in
//                    DispatchQueue.main.async {
//                        switch result {
//                        case .success(let busStops):
//                            self.dataLoaded = true
//            }
//            
//                        
//                        // Add markers for all hotspots
//                        for busStop in busStops {
//                            if let lat = Double(busStop.latitude),
//                               let long = Double(busStop.longitude) {
//                                self.addMarker(
//                                    to: mapView,
//                                    lat: lat,
//                                    long: long,
//                                    title: hotspot.name,
//                                    snippet: hotspot.description.prefix(50) + "..."
//                                )
//                            }
//                        }
//                        
//                        // Adjust camera to show all markers if needed
//                        if let firstHotspot = hotspots.first,
//                           let lat = Double(firstHotspot.latitude),
//                           let long = Double(firstHotspot.longitude) {
//                            mapView.animate(toLocation: CLLocationCoordinate2D(latitude: lat, longitude: long))
//                        }
//                    case .failure(let error):
//                        print("Error loading hotspots: \(error.localizedDescription)")
//                    }
//                }
//            }
//        }
//        
//        // Simple function to add a marker at specified coordinates
//        func addMarker(to mapView: GMSMapView, lat: Double, long: Double, title: String? = nil, snippet: String? = nil) {
//            let marker = GMSMarker()
//            marker.position = CLLocationCoordinate2D(latitude: lat, longitude: long)
//            marker.title = title
//            marker.snippet = snippet
//            marker.icon = GMSMarker.markerImage(with: .red)
//            marker.map = mapView
//        }
//    }
//    
//    func makeCoordinator() -> Coordinator {
//        Coordinator(self)
//    }
//    
//    func makeUIView(context: Context) -> GMSMapView {
//        let camera = GMSCameraPosition.camera(withLatitude: 22.3, longitude: 114.2, zoom: 11)
//        let mapView = GMSMapView(frame: .zero, camera: camera)
//        mapView.delegate = context.coordinator as? GMSMapViewDelegate
//        
//        return mapView
//    }
//
//    func updateUIView(_ uiView: GMSMapView, context: Context) {
//        // Load data only once using coordinator
//        context.coordinator.loadBusRoute()(mapView: uiView)
//        
//        // If we have pre-loaded hotspots, display them
//        if !hotspots.isEmpty {
//            uiView.clear()
//            
//            // Add the default marker
//            context.coordinator.addMarker(
//                to: uiView,
//                lat: 22.3906501,
//                long: 114.1954869,
//                title: "ShatinIve",
//                snippet: "Test Location"
//            )
//            
//            // Add markers for all hotspots
//            for hotspot in hotspots {
//                if let lat = Double(hotspot.latitude),
//                   let long = Double(hotspot.longitude) {
//                    context.coordinator.addMarker(
//                        to: uiView,
//                        lat: lat,
//                        long: long,
//                        title: hotspot.name,
//                        snippet: hotspot.description.prefix(50) + "..."
//                    )
//                }
//            }
//        }
//    }
//}
struct MapMarker: Identifiable {
    let id = UUID()
    let latitude: Double
    let longitude: Double
    let title: String?
    let snippet: String?
}

struct MapViewWrapper: UIViewRepresentable {
    var markers: [MapMarker]
    
    func makeUIView(context: Context) -> GMSMapView {
        let camera = GMSCameraPosition.camera(withLatitude: 22.3, longitude: 114.2, zoom: 11)
        let mapView = GMSMapView(frame: .zero, camera: camera)
        return mapView
    }

    func updateUIView(_ uiView: GMSMapView, context: Context) {
        // Clear existing markers
        uiView.clear()
        
        // Add initial sample marker for testing
        addMarker(to: uiView, lat: 22.4086793, long: 114.2002373, title: "Test Location", snippet: "Oh no here")
        
        // Add all markers from the array
        for marker in markers {
            addMarker(to: uiView, lat: marker.latitude, long: marker.longitude, title: marker.title, snippet: marker.snippet)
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
#Preview {
    ViewRouteBusStopList(route: "1A", bound: "O", serviceType: "1", dest: "Star Ferry")
}

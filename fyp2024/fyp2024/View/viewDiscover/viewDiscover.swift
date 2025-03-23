//
//  Map.swift
//  fyp2024
//
//  Created by Delta Lamda on 17/12/2024.
//

import SwiftUI
import MapKit

struct viewDiscover: View {
    @State private var name = ""
    @State private var text = ""
    @State private var firstTime = true
    @State private var showingAlert = false
    @State private var isLocating = false
    @State private var hotSpots: [mapPin] = []
    @State private var cameraPosition: MapCameraPosition = .region(
            MKCoordinateRegion(
                center: CLLocationCoordinate2D(latitude: 22.390_883, longitude: 114.198_002),
                span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
            )
        )
    @FocusState private var isTextFieldFocused: Bool
    @State private var currentLocation: CLLocationCoordinate2D?
    @StateObject private var location = controllerLocation()
    @State private var mapSelection: UUID?
    @State private var route: MKRoute?
    
    var buttonBorderShape: some View {
            Circle()
            .fill(Color.white)
            .stroke(LinearGradient(gradient: Gradient(colors: [.colorLofiPink, .colorLofiBlue]), startPoint: .bottom, endPoint: .top), lineWidth: 3.5)
                .opacity(0.9)
                .frame(width: 70, height: 70)
        }
    
    var body: some View {
        ZStack{
            
            Map(position: $cameraPosition, selection: $mapSelection) {
                //Hotspot Pins
                ForEach(hotSpots) { hotSpot in
                    Marker(hotSpot.name, coordinate: hotSpot.coordinate)
                        .tag(hotSpot.id)
                }
                //Current Pin
                if let currentLoc = currentLocation {
                    Annotation("Your location", coordinate: currentLoc) {
                        ZStack {
                            Circle()
                                .frame(width: 32, height: 32)
                                .foregroundStyle(.blue.opacity(0.25))
                            Circle()
                                .frame(width: 20, height: 20)
                                .foregroundStyle(.white)
                            Circle()
                                .frame(width: 12, height: 12)
                                .foregroundStyle(.blue)
                        }
                    }
                }
                if let route = route {
                    MapPolyline(route.polyline)
                        .stroke(.yellow, lineWidth: 5)
                }
            }
            .onChange(of: mapSelection) { oldValue, newValue in
                if let selectedID = newValue,
                   let selectedHotSpot = hotSpots.first(where: { $0.id == selectedID }) {
                    calculateRoute(to: selectedHotSpot.coordinate)
                } else {
                    route = nil
                }
            }
            
            if isLocating {
                    ProgressView()
                        .progressViewStyle(CircularProgressViewStyle())
                        .scaleEffect(3.0)
                }
            
            VStack{
                ViewTextField(width: 350, hintText:  "Enter to Search" , text: $text)
                    .padding(.horizontal)
                    .padding(.top, 8)
                    .focused($isTextFieldFocused)
                    .submitLabel(.search)
                    .onChange(of: text) { _ in
                        search()
                    }
                    .submitLabel(.search)
                    .onSubmit {
                        search()
                        isTextFieldFocused = false
                    }
                
                
                Spacer()
                HStack{
                    Spacer()
                    buttonBorderShape
                        .overlay{
                            Button(action:{
                               updateLoc()
                            }){
                                Image(systemName: "location")
                                    .foregroundStyle(Color.purple)
                                    .font(Font.system(size: 30))
                                    .frame(alignment: .center)
                                
                            }
                        }
                            .padding(.trailing, 20)
                            .padding(.bottom, 20)
                        
                }

            }
            
        }.onAppear{
            location.getHotSpot()
            location.getModelAnchor()
            // Load old Pins
            if location.fileExists() {
                if let loadedHotSpots = location.readLocalData() {
                    hotSpots = loadedHotSpots.filter { $0.status == "active" }
                }
            }

            // Update Pins
            DispatchQueue.main.asyncAfter(deadline: .now() + 15.0) {
                if let loadedHotSpots = location.readLocalData() {
                    hotSpots = loadedHotSpots.filter { $0.status == "active" }
                }
            }
        }
    }
    
    private func updateLoc() {
        location.requestLocation()
        self.isLocating = true
        
        //Delay to ensure current loc is got
        DispatchQueue.main.asyncAfter(deadline: .now() + 10.0) {
            self.isLocating = false
            
            print("located");
            
            let coords = location.getCoordinates()
            let coordinate = CLLocationCoordinate2D(latitude: coords.latitude, longitude: coords.longitude)
            let span = MKCoordinateSpan(latitudeDelta: 0.007, longitudeDelta: 0.007)
            let loc = MKCoordinateRegion(center: coordinate, span: span)
            
            self.cameraPosition = .region(loc)
            //Current loc pin
            self.currentLocation = coordinate
        }
    }
    
    private func search() {
        guard !text.isEmpty else {
            if let loadedHotSpots = location.readLocalData() {
                hotSpots = loadedHotSpots.filter { $0.status == "active" }
            }
            return
        }
        
        //Filter hotspots
        if let loadedHotSpots = location.readLocalData() {
            hotSpots = loadedHotSpots.filter {
                $0.status == "active" &&
                $0.name.lowercased().contains(text.lowercased())
            }
        }
        
        //Goto the hotspot
        if let firstMatch = hotSpots.first {
            let coordinate = firstMatch.coordinate
            let span = MKCoordinateSpan(latitudeDelta: 0.007, longitudeDelta: 0.007)
            let region = MKCoordinateRegion(center: coordinate, span: span)
            cameraPosition = .region(region)
        }
    }
    
    private func calculateRoute(to destination: CLLocationCoordinate2D) {
        guard let sourceCoordinate = currentLocation else { return }
            
        let sourcePlacemark = MKPlacemark(coordinate: sourceCoordinate)
        let destinationPlacemark = MKPlacemark(coordinate: destination)
            
        let sourceItem = MKMapItem(placemark: sourcePlacemark)
        let destinationItem = MKMapItem(placemark: destinationPlacemark)
            
        let directionRequest = MKDirections.Request()
        directionRequest.source = sourceItem
        directionRequest.destination = destinationItem
        directionRequest.transportType = .walking
            
        let directions = MKDirections(request: directionRequest)
            
        directions.calculate { response, error in
            guard let response = response else {
                print("Error calculating route: \(error?.localizedDescription ?? "Unknown error")")
                return
            }
            
            self.route = response.routes.first
            // Update the map camera to show the entire route
            if let routeRect = self.route?.polyline.boundingMapRect {
                self.cameraPosition = .rect(routeRect)
            }
        }
    }
}

#Preview {
    viewDiscover()
}

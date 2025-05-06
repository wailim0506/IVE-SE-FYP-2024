//
//  Map.swift
//  fyp2024
//
//  Created by Delta Lamda on 17/12/2024.
//

import SwiftUI
import MapKit

struct viewDiscover: View {
    @EnvironmentObject var locManager: controllerLocation
    
    @State private var viewNavigationPresented = false
    @State private var name = ""
    @State private var text = ""
    @State private var firstTime = true
    @State private var showingAlert = false
    @State private var hotSpots: [mapPin] = []
    @State private var cameraPosition: MapCameraPosition = .region(
            MKCoordinateRegion(
                center: CLLocationCoordinate2D(latitude: 22.390_883, longitude: 114.198_002),
                span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
            )
        )
    @FocusState private var isTextFieldFocused: Bool
    @State private var currentLocation: CLLocationCoordinate2D?
    @State private var mapSelection: UUID?
    @State private var route: MKRoute?
    
    var buttonBorderShape: some View {
            Circle()
            .fill(Color(.systemBackground))
            .stroke(LinearGradient(gradient: Gradient(colors: [.colorLofiPink, .colorLofiBlue]), startPoint: .bottom, endPoint: .top), lineWidth: 3.5)
                .opacity(0.9)
                .frame(width: 50, height: 50)
        }
    
    var body: some View {
        ZStack{
            HotspotMapView()
            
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
                    VStack {
                        buttonBorderShape
                            .overlay{
                                Button(action:{
                                    viewNavigationPresented = true
                                }){
                                    Image(systemName: "figure.walk.diamond")
                                        .foregroundStyle(Color.purple)
                                        .font(Font.system(size: 24))
                                        .frame(alignment: .center)
                                    
                                }
                            }
                            .fullScreenCover(isPresented: $viewNavigationPresented) {
                                StoryboardARView()  // Use our new storyboard bridge
                                    .edgesIgnoringSafeArea(.all)
                            }
                        buttonBorderShape
                            .overlay{
                                Button(action:{
                                   updateLoc()
                                }){
                                    Image(systemName: "location")
                                        .foregroundStyle(Color.purple)
                                        .font(Font.system(size: 24))
                                        .frame(alignment: .center)
                                    
                                }
                            }
                                .padding(.bottom, 20)
                    }
                    .padding(.trailing, 25)
                }
            }
            
        }.onAppear{
            locManager.getHotSpot()
            locManager.getModelAnchor()
            // Load old Pins
            if locManager.fileExists() {
                if let loadedHotSpots = locManager.readLocalData() {
                    hotSpots = loadedHotSpots.filter { $0.status == "active" }
                }
            }

            // Update Pins
            DispatchQueue.main.asyncAfter(deadline: .now() + 15.0) {
                if let loadedHotSpots = locManager.readLocalData() {
                    hotSpots = loadedHotSpots.filter { $0.status == "active" }
                }
            }
        }
    }
    
    private func updateLoc() {
        let coords = locManager.getCoordinates()
        print("located", coords);
        let coordinate = CLLocationCoordinate2D(latitude: coords.latitude, longitude: coords.longitude)
        let span = MKCoordinateSpan(latitudeDelta: 0.007, longitudeDelta: 0.007)
        let loc = MKCoordinateRegion(center: coordinate, span: span)
            
        self.cameraPosition = .region(loc)
        //Current loc pin
        self.currentLocation = coordinate
    }
    
    private func search() {
        guard !text.isEmpty else {
            if let loadedHotSpots = locManager.readLocalData() {
                hotSpots = loadedHotSpots.filter { $0.status == "active" }
            }
            return
        }
        
        //Filter hotspots
        if let loadedHotSpots = locManager.readLocalData() {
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

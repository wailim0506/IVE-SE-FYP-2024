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
    @StateObject private var location = controllerLocation()
    
    var buttonBorderShape: some View {
            Circle()
            .fill(Color.white)
            .stroke(LinearGradient(gradient: Gradient(colors: [.colorLofiPink, .colorLofiBlue]), startPoint: .bottom, endPoint: .top), lineWidth: 3.5)
                .opacity(0.9)
                .frame(width: 70, height: 70)
        }
    
    var body: some View {
        ZStack{
            
            Map(position: $cameraPosition, bounds: nil) {
                ForEach(hotSpots) { hotSpot in
                    Marker(hotSpot.name, coordinate: hotSpot.coordinate)
                        .tint(.red)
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
                Spacer()
                HStack{
                    Spacer()
                    buttonBorderShape
                        .overlay{
                            Button(action:{
                                if firstTime {
                                    showingAlert = true
                                } else {
                                    updateLoc()
                                }
                            }){
                                Image(systemName: "location")
                                    .foregroundStyle(Color.purple)
                                    .font(Font.system(size: 30))
                                    .frame(alignment: .center)
                                
                            }
                            .alert("Allow Location Access", isPresented: $showingAlert) {
                                Button("OK") {
                                    firstTime = false
                                    updateLoc()
                                }
                                Button("Cancel", role: .cancel) { }
                            } message: {
                                Text("Would you like to share your current location?")
                            }
                        }
                            .padding(.trailing, 20)
                            .padding(.bottom, 20)
                        
                }

            }
            
        }.onAppear{
            location.getHotSpot()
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
        }
    }
}

#Preview {
    viewDiscover()
}

//
//  viewLocation.swift
//  fyp2024
//
//  Created by HwH on 4/22/20.
//

import SwiftUI
import MapKit

struct ViewLocation: View {
    let latitude: Double
    let longitude: Double
    let placeName: String
    
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ZStack {
            Map(coordinateRegion: .constant(
                MKCoordinateRegion(
                    center: CLLocationCoordinate2D(latitude: latitude, longitude: longitude),
                    span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
                )
            ), annotationItems: [Location(
                id: UUID(),
                name: placeName,
                coordinate: CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
            )]) { location in
                MapPin(coordinate: location.coordinate)
            }
            .ignoresSafeArea()
            
            VStack {
                HStack {
                    Spacer()
                    Button(action: {
                        dismiss()
                    }) {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundStyle(.gray)
                            .font(.title)
                            .background(Circle().fill(Color.black.opacity(0.5)))
                    }
                    .padding(.top, 20)
                    .padding(.trailing, 20)
                }
                Spacer()
            }
        }
    }
}

struct Location: Identifiable {
    let id: UUID
    let name: String
    let coordinate: CLLocationCoordinate2D
}

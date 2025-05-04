//
//  LocationData.swift
//  fyp2024
//
//  Created by Delta Lamda on 5/5/2025.
//

import MapKit

struct LocationData {
    var destinationLocation: CLLocation!
    var annotations: [POIAnnotation]
    var legs: [[CLLocationCoordinate2D]]
    var steps: [MKRoute.Step]
}

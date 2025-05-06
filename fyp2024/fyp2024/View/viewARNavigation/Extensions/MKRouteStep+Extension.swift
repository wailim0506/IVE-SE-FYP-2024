//
//  MKRouteStep+Extension.swift
//  fyp2024
//
//  Created by Delta Lamda on 5/5/2025.
//

import MapKit

// Get a CLLocation from a route step

extension MKRoute.Step {
    func getLocation() -> CLLocation {
        return CLLocation(latitude: polyline.coordinate.latitude, longitude: polyline.coordinate.longitude)
    }
}

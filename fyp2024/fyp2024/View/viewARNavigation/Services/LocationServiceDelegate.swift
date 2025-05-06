//
//  LocationServiceDelegate.swift
//  fyp2024
//
//  Created by Delta Lamda on 5/5/2025.
//

import CoreLocation

protocol LocationServiceDelegate: class {
    func trackingLocation(for currentLocation: CLLocation)
    func trackingLocationDidFail(with error: Error)
}

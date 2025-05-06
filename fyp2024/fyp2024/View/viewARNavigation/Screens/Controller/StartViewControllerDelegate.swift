//
//  StartViewControllerDelegate.swift
//  fyp2024
//
//  Created by Delta Lamda on 5/5/2025.
//

import MapKit

protocol StartViewControllerDelegate: class {
    func startNavigation(tapped: Bool)
    func startNavigation(with route: [POIAnnotation], for destination: CLLocation, and legs: [[CLLocationCoordinate2D]], and step: [MKRoute.Step])
}

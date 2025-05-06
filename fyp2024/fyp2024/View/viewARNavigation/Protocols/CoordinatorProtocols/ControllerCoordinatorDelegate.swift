//
//  ControllerCoordinatorDelegate.swift
//  fyp2024
//
//  Created by Delta Lamda on 5/5/2025.
//

import MapKit

protocol ControllerCoordinatorDelegate: CoordinatorDelegate {
    func transitionCoordinator(type: CoordinatorType)
    func setLocationData(for route: [POIAnnotation], with destination: CLLocation, and legs: [[CLLocationCoordinate2D]], and steps: [MKRoute.Step])
}

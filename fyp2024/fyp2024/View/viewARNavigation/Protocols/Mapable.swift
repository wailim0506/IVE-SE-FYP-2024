//
//  Mapable.swift
//  fyp2024
//
//  Created by Delta Lamda on 5/5/2025.
//
import MapKit

protocol Mapable: AnyObject  {
    var startingLocation: CLLocation! { get set }
    var mapView: MKMapView! { get set }
}

extension Mapable {
    
    func centerMapInInitialCoordinates() {
        if startingLocation != nil {
            DispatchQueue.main.async {
                self.mapView.setCenter(self.startingLocation.coordinate, animated: true)
                let latDelta: CLLocationDegrees = 0.004
                let lonDelta: CLLocationDegrees = 0.004
                let span = MKCoordinateSpan(latitudeDelta: latDelta, longitudeDelta: lonDelta)
                let region = MKCoordinateRegion(center: self.startingLocation.coordinate, span: span)
                self.mapView.setRegion(region, animated: false)
            }
        }
    }
}

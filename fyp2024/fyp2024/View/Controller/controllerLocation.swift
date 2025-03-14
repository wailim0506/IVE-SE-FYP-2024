//
//  controllerLocation.swift
//  fyp2024
//
//  Created by HwH on 3/14/25.
//

import Foundation
import CoreLocation

class controllerLocation: NSObject, ObservableObject, CLLocationManagerDelegate {
    private let manager = CLLocationManager()
    @Published var location: CLLocation?
    private var latitude:Double = 0
    private var longitude:Double = 0

    override init() {
        super.init()
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyBest
        manager.distanceFilter = kCLDistanceFilterNone
    }

    //Get current latitude and longitude
    func requestLocation() {
        let status = manager.authorizationStatus
        switch status {
        case .notDetermined:
            manager.requestWhenInUseAuthorization()
        case .authorizedWhenInUse, .authorizedAlways:
            manager.requestLocation()
        case .denied, .restricted:
            print("Location access denied or restricted")
        @unknown default:
            break
        }
    }
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        location = locations.first
        manager.stopUpdatingLocation()
        if let loc = location {
            latitude = loc.coordinate.latitude
            longitude = loc.coordinate.longitude
            print("Loaction got! Latitude: \(latitude), Longitude: \(longitude)")
        }
    }

    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        print("Failed to get location: \(error.localizedDescription)")
    }
    
    //Return current coordinates
    func getCoordinates() -> (latitude: Double, longitude: Double) {
        if(latitude != 0 && longitude != 0){
            return (latitude, longitude)
        }else{
            print("Time out")
            return (0, 0)
        }
    }
}

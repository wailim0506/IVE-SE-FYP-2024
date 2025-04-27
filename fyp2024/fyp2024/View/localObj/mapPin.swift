//
//  mapPin.swift
//  fyp2024
//
//  Created by HwH on 3/15/25.
//

import Foundation
import MapKit

//Remove outter JSON
struct HotSpotJSON: Codable {
    var status: String
    var data: [mapPin]
}

struct mapPin: Identifiable, Codable {
    let id = UUID()
    let name: String
    let latitude: String
    let longitude: String
    let status: String
    
    var coordinate: CLLocationCoordinate2D {
        guard let lat = Double(latitude), let lon = Double(longitude) else {
            return CLLocationCoordinate2D(latitude: 0, longitude: 0)
        }
        return CLLocationCoordinate2D(latitude: lat, longitude: lon)
    }
    
    enum CodingKeys: String, CodingKey {
        case name = "Name"
        case latitude
        case longitude
        case status = "Status"
    }
}

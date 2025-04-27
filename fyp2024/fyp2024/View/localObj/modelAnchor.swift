//
//  modelAnchor.swift
//  fyp2024
//
//  Created by HwH on 3/23/25.
//
import Foundation

struct ModelAnchorJSON: Codable {
    var status: String
    var data: [modelAnchor]
}

struct modelAnchor: Identifiable, Codable {
    var id: String
    var ModelID: String
    var HotSpotID: String
    var AudioID: String
    var Status: String
    var Latitude: String
    var Longitude: String
    var Altitude: String
    var Tilt: String
    var Roll: String
    var Scale: String
    
    enum CodingKeys: String, CodingKey {
        case id = "ModelAnchorID"
        case ModelID = "ModelID"
        case HotSpotID = "HotSpotID"
        case AudioID = "AudioID"
        case Status = "Status"
        case Latitude = "Latitude"
        case Longitude = "Longitude"
        case Altitude = "Altitude"
        case Tilt = "Tilt"
        case Roll = "Roll"
        case Scale = "Scale"
    }
}

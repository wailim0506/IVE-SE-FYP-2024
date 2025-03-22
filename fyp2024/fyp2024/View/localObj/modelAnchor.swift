//
//  modelAnchor.swift
//  fyp2024
//
//  Created by HwH on 3/23/25.
//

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
    var Rol: String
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
        case Rol = "Rol"
        case Scale = "Scale"
    }
}

//
//  hotspot.swift
//  fyp2024
//
//  Created by Delta Lamda on 9/2/2025.
//
//Remove outter JSON
struct HSJSON: Codable {
    var status: String
    var data: [HotSpot]
}


struct HotSpot: Identifiable, Codable {
    var id: String
    var name: String
    var description: String
    var coverImage: String
    var status: String
    var latitude: String
    var longitude: String
    var altitude: String
    var scope: String

    enum CodingKeys: String, CodingKey {
        case id = "HotSpotID"
        case name = "Name"
        case description = "Description"
        case coverImage = "CoverImage"
        case status = "Status"
        case latitude = "latitude"
        case longitude = "longitude"
        case altitude = "altitude"
        case scope = "Scope"
    }
}

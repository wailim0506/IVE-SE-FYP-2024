//
//  busStop.swift
//  forTesting
//
//  Created by Delta Lamda on 19/3/2025.
//

import Foundation

struct busStop: Identifiable, Codable {
    var id: String
    var name_en: String
    var name_tc: String
    var name_sc: String
    var lat: String
    var long: String
    
    enum CodingKeys: String, CodingKey {
        case id = "stop"
        case name_en = "name_en"
        case name_tc = "name_tc"
        case name_sc = "name_sc"
        case lat = "lat"
        case long = "long"
    }
}

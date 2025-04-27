//
//  route.swift
//  forTesting
//
//  Created by Delta Lamda on 18/3/2025.
//

import Foundation

struct route: Identifiable, Codable {
    var id: String {
        return "\(route)\(bound)\(serviceType)"
    }
    var route: String
    var dest_en: String
    var orig_en: String
    var dest_tc: String
    var orig_tc: String
    var dest_sc: String
    var orig_sc: String
    var bound: String // direction, only inbound or outbound
    var serviceType: String

    enum CodingKeys: String, CodingKey {
        case route = "route"
        case dest_en = "dest_en"
        case orig_en = "orig_en"
        case dest_tc = "dest_tc"
        case orig_tc = "orig_tc"
        case dest_sc = "dest_sc"
        case orig_sc = "orig_sc"
        case bound = "bound"
        case serviceType = "service_type"
    }
}

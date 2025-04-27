//
//  routeStop.swift
//  forTesting
//
//  Created by Delta Lamda on 20/3/2025.
//

import Foundation

struct routeStop: Identifiable, Codable {
    var id: String {
        return "\(route)\(bound)\(serviceType)\(seq)"
    }
    var route: String
    var bound: String // direction, only inbound or outbound
    var serviceType: String
    var seq: String
    var stop: String

    enum CodingKeys: String, CodingKey {
        case route = "route"
        case bound = "bound"
        case serviceType = "service_type"
        case seq = "seq"
        case stop = "stop"
    }
}

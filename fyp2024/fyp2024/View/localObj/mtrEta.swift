//
//  mtrEta.swift
//  forTesting
//
//  Created by Delta Lamda on 22/3/2025.
//

import Foundation

struct MtrEtaResponse: Codable {
    var data: [String: MtrEtaData]
    var status: Int
    var message: String
}

struct MtrEtaData: Codable {
    var UP: [MtrEtaItem]
    var DOWN: [MtrEtaItem]
}

struct MtrEtaItem: Codable, Identifiable {
    var id: String {
        return "\(seq)\(dest)\(plat)\(time)"
    }
    var seq: String
    var dest: String
    var plat: String
    var time: String
    var ttnt: String
    var valid: String
    var source: String

    enum CodingKeys: String, CodingKey {
        case seq = "seq"
        case dest = "dest"
        case plat = "plat"
        case time = "time"
        case ttnt = "ttnt"
        case valid = "valid"
        case source = "source"
    }
}

struct stationInfo: Codable {
    var id: String
    var en_name: String
    var zh_name: String

    enum CodingKeys: String, CodingKey {
        case id = "vid"
        case en_name = "en_name"
        case zh_name = "zh_name"
    }
    
}

struct lineInfo: Codable {
    var id: String
    var en_name: String
    var zh_name: String
    var zh_simplified: String
    
    enum CodingKeys: String, CodingKey {
        case id = "vid"
        case en_name = "en_name"
        case zh_name = "zh_name"
        case zh_simplified = "zh_simplified"
    }
}

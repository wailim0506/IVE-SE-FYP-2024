import Foundation

struct eta: Identifiable, Codable {
    var id: String {
        return "\(route)\(dir)\(serviceType)\(seq)\(etaSeq)"
    }
    var co: String
    var route: String
    var dir: String
    var serviceType: Int
    var seq: Int
    var dest_tc: String
    var dest_sc: String
    var dest_en: String
    var etaSeq: Int
    var eta: String
    var rmk_tc: String
    var rmk_sc: String
    var rmk_en: String
    var data_timestamp: String

    enum CodingKeys: String, CodingKey {
        case co = "co"
        case route = "route"
        case dir = "dir"
        case serviceType = "service_type"
        case seq = "seq"
        case dest_tc = "dest_tc"
        case dest_sc = "dest_sc"
        case dest_en    = "dest_en"
        case etaSeq = "eta_seq"
        case eta = "eta"
        case rmk_tc = "rmk_tc"
        case rmk_sc = "rmk_sc"
        case rmk_en = "rmk_en"
        case data_timestamp = "data_timestamp"
    }
}

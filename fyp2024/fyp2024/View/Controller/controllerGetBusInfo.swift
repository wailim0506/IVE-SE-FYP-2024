//
//  controllerGetBusInfo.swift
//
//  Created by Delta Lamda on 22/3/2025.
//

import Foundation

struct BusStopResponse: Codable {
    var generated_timestamp: String
    var data: busStop
}
struct ETAResponse: Codable {
    var generated_timestamp: String
    var data: [eta]
}
struct RouteResponse: Codable {
    var generated_timestamp: String
    var data: [route]
}
struct RouteBusStopResponse: Codable {
//    var generated_timestamp: String
    var data: [routeStop]
}
struct SpecBusStopResponse: Codable {
    var generated_timestamp: String
    var data: [busStop]
}

struct RouteJson: Codable {
    var generated_timestamp: String
    var data: [route]
}
struct RouteStopJson: Codable {
    var generated_timestamp: String
    var data: [routeStop]
}

class controllerGetBusInfo{
    static func fetchRouteBusStops(stopID: String, completion: @escaping (Result<busStop, Error>) -> Void) {
        
        let urlString = "https://data.etabus.gov.hk/v1/transport/kmb/stop/\(stopID)"
        guard let url = URL(string: urlString) else { return }

        let task = URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }

            guard let data = data else { return }
            do {
                let jsonResponse = try JSONDecoder().decode(BusStopResponse.self, from: data)
                completion(.success(jsonResponse.data))
            } catch {
                print("Failed to decode JSON: \(error)")
                completion(.failure(error))
            }
        }
        task.resume()
        
    }
static func fetchEta(stopID: String, route: String, serviceType: String, completion: @escaping (Result<[eta], Error>) -> Void) {
        let urlString = "https://data.etabus.gov.hk/v1/transport/kmb/eta/\(stopID)/\(route)/\(serviceType)"
        guard let url = URL(string: urlString) else { return }

        let task = URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }

            guard let data = data else { return }
            do {
                let jsonResponse = try JSONDecoder().decode(ETAResponse.self, from: data)
                completion(.success(jsonResponse.data))
            } catch {
                print("Failed to decode JSON: \(error)")
                completion(.failure(error))
            }
        }
        task.resume()
    }

    static func fetchRoute(completion: @escaping (Result<[route], Error>) -> Void) {//finished, get all route, not in use, we use local data
        guard let url = URL(string: "https://data.etabus.gov.hk/v1/transport/kmb/route/") else { return }

        let task = URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }

            guard let data = data else { return }
            do {
                let jsonResponse = try JSONDecoder().decode(RouteResponse.self, from: data)
                completion(.success(jsonResponse.data))
            } catch {
                print("Failed to decode JSON: \(error)")
                completion(.failure(error))
            }
        }
        task.resume()
    }

    static func fetchRouteBusStopID(route: String, bound: String, serviceType: String, completion: @escaping (Result<[routeStop], Error>) -> Void) {
        var direction:String = ""
        
        if bound == "O" {
            direction = "outbound"
        } else if bound == "I" {
            direction = "inbound"
        } else {
            direction = "unknown" // Optional: handle other cases
        }
        
        let urlString = "https://data.etabus.gov.hk/v1/transport/kmb/route-stop/\(route)/\(direction)/\(serviceType)"
        guard let url = URL(string: urlString) else { return }
        
        let task = URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let data = data else { return }
            do {
                let jsonResponse = try JSONDecoder().decode(RouteBusStopResponse.self, from: data)
                completion(.success(jsonResponse.data))
            } catch {
                print("Failed to decode JSON: \(error)")
                completion(.failure(error))
            }
        }
        task.resume()
    }

    static func fetchBusTopInfo(stopID: String, completion: @escaping (Result<busStop, Error>) -> Void) {
        
        let urlString = "https://data.etabus.gov.hk/v1/transport/kmb/stop/\(stopID)"
        guard let url = URL(string: urlString) else { return }

        let task = URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }

            guard let data = data else { return }
            do {
                let jsonResponse = try JSONDecoder().decode(BusStopResponse.self, from: data)
                completion(.success(jsonResponse.data))
            } catch {
                print("Failed to decode JSON: \(error)")
                completion(.failure(error))
            }
        }
        task.resume()
        
    }

}

func calculateEtaInMin(_ givenTime: String) -> Int? {
       let dateFormatter = ISO8601DateFormatter()
       guard let date = dateFormatter.date(from: givenTime) else {
           print("Error: time calculation - incorrect time format")
           return nil
       }
       
       let currentDate = Date()
       let difference = date.timeIntervalSince(currentDate)
       let minutesDifference = Int(difference / 60)
   if minutesDifference < 0 {
       let minutesDifference = 0
   }
       
       return minutesDifference
   }


func loadBusRoute() -> [route] {
    guard let url = Bundle.main.url(forResource: "BusRouteList", withExtension: "json"),
          let data = try? Data(contentsOf: url) else {
        print("Error step1")
        return []
    }
    
    do {
//        return try JSONDecoder().decode([route].self, from: data)//return this if nth wrong
        
        let response = try JSONDecoder().decode(RouteResponse.self, from: data)
                return response.data
        
    } catch {
        print("Error decoding JSON: \(error)")
        return []
    }
}

func loadBusRouteStop() -> [routeStop] {
    guard let url = Bundle.main.url(forResource: "BusRouteStop", withExtension: "json"),
          let data = try? Data(contentsOf: url) else {
        print("Error step1")
        return []
    }
    
    do {
//        return try JSONDecoder().decode([route].self, from: data)//return this if nth wrong
        
        let response = try JSONDecoder().decode(RouteStopJson.self, from: data)
                return response.data
        
    } catch {
        print("Error decoding JSON: \(error)")
        return []
    }
}




//func saveBusRoute(_ route: [route]) { // Use If u have anything to update. (a sample)
//    do {
////        let data = try JSONEncoder().encode(route)
//        let response = RouteResponse(generated_timestamp: "", data: route)
//                let data = try JSONEncoder().encode(response)
//
//        let documentsDirectory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
//        let fileURL = documentsDirectory.appendingPathComponent("BusRouteList.json")
//        try data.write(to: fileURL)
//    } catch {
//        print("Error saving JSON: \(error)")
//    }
//}

//
//  controllerGetTrain.swift
//
//  Created by Delta Lamda on 22/3/2025.
//

import Foundation

class controllerGetTrain {
    static func getTrainEta(line: String, sta: String, completion: @escaping (Result<MtrEtaData, Error>) -> Void) {
        let urlString = "https://rt.data.gov.hk/v1/transport/mtr/getSchedule.php?line=\(line)&sta=\(sta)"
        guard let url = URL(string: urlString) else { return }
        
        let task = URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                completion(.failure(error))
                print("step1 fail")
                return
            }
            
            guard let data = data else { return }
            do {
                let jsonResponse = try JSONDecoder().decode(MtrEtaResponse.self, from: data)
                print("step2 fail")
                if let mtrEtaData = jsonResponse.data["\(line)-\(sta)"] {
                    completion(.success(mtrEtaData))
                } else {
                    completion(.failure(NSError(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: "Data not found for line and station"])))
                }
            } catch {
                print("Failed to decode JSON: \(error)")
                completion(.failure(error))
            }
        }
        task.resume()
    }
    
    static func getTrainDestName(abreName: String) -> String {
        guard let url = Bundle.main.url(forResource: "mtrStation", withExtension: "json"),
              let data = try? Data(contentsOf: url) else {
            print("Error: Failed to read mtrStation.json")
            return "Error: Data not found"
        }
        
        do {
            let stations = try JSONDecoder().decode([String: Station].self, from: data)
            if let station = stations[abreName] {
                return station.en_name
            } else {
                return "Error: Station not found"
            }
        } catch {
            print("Error decoding JSON: \(error)")
            return "Error: Decoding failed"
        }
    }
    static func getTrainLineName(abreName: String) -> String {
        guard let url = Bundle.main.url(forResource: "mtrLine", withExtension: "json"),
              let data = try? Data(contentsOf: url) else {
            print("Error: Failed to read mtrStation.json")
            return "Error: Data not found"
        }
        
        do {
            let stations = try JSONDecoder().decode([String: Station].self, from: data)
            if let station = stations[abreName] {
                return station.en_name
            } else {
                return "Error: Station not found"
            }
        } catch {
            print("Error decoding JSON: \(error)")
            return "Error: Decoding failed"
        }
    }
    
    static func getAllStationNames(language: String) -> [String: String] {
        guard let url = Bundle.main.url(forResource: "mtrStation", withExtension: "json"),
              let data = try? Data(contentsOf: url) else {
            print("Error: Failed to read mtrStation.json")
            return [:]
        }
        
        do {
            let stations = try JSONDecoder().decode([String: Station].self, from: data)
            var result: [String: String] = [:]
            for (key, station) in stations {
                switch language {
                case "en":
                    result[key] = station.en_name
                case "tc":
                    result[key] = station.zh_name
                default:
                    result[key] = station.en_name
                }
            }
            return result
        } catch {
            print("Error decoding JSON: \(error)")
            return [:]
        }
    }
    static func getAllStations() -> [String: Station] {
        guard let url = Bundle.main.url(forResource: "mtrStation", withExtension: "json"),
              let data = try? Data(contentsOf: url) else {
            print("Error: Failed to read mtrStation.json")
            return [:]
        }
        
        do {
            let stations = try JSONDecoder().decode([String: Station].self, from: data)
            return stations
        } catch {
            print("Error decoding JSON: \(error)")
            return [:]
        }
    }
    
    static func getAllLines() -> [String: Line] {
        guard let url = Bundle.main.url(forResource: "mtrLine", withExtension: "json"),
              let data = try? Data(contentsOf: url) else {
            print("Error: Failed to read mtrLine.json")
            return [:]
        }
        
        do {
            let lines = try JSONDecoder().decode([String: Line].self, from: data)
            return lines
        } catch {
            print("Error decoding JSON: \(error)")
            return [:]
        }
    }
    static func getETA(from givenTime: String) -> Int? {
        let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
            guard let date = dateFormatter.date(from: givenTime) else {
                print("Error: Incorrect time format")
                return nil
            }
            
            let currentDate = Date()
            let difference = abs(currentDate.timeIntervalSince(date))
            let minutesDifference = Int(difference / 60)
            
            return minutesDifference
    }
}

struct Station: Codable {
    var vid: String?
    var en_name: String
    var zh_name: String
}

struct Line: Codable {
    var vid: String?
    var en_name: String
    var zh_name: String
    var zh_simplified: String?
}

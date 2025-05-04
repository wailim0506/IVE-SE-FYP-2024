//
//  controllerGetHotspot.swift
//  fyp2024
//
//  Created by Delta Lamda on 9/2/2025.
//

import Foundation
import SwiftUI

struct HotSpotResponse: Codable {
    var status: String
    var data: [HotSpot]
}

class controllerGetHotspot {
    static func fetchData(completion: @escaping (Result<[HotSpot], Error>) -> Void) {
        guard let url = URL(string: "http://\(ApiConfig.shared.baseURL):8000/api/hotspot.php") else { return }

        let task = URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }

            guard let data = data else { return }
            do {
                let jsonResponse = try JSONDecoder().decode(HotSpotResponse.self, from: data)
                completion(.success(jsonResponse.data))
            } catch {
                completion(.failure(error))
            }
        }
        task.resume()
    }
}

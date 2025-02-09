//
//  controllerModelInfo.swift
//  fyp2024
//
//  Created by Delta Lamda on 10/2/2025.
//

import Foundation

struct Model: Identifiable, Codable {
    var id: String
    var modelName: String
    var modelFileName: String
    var previewImgName: String
    var description: String

    enum CodingKeys: String, CodingKey {
        case id = "ModelID"
        case modelName = "ModelName"
        case modelFileName = "ModelFileName"
        case previewImgName = "PreviewImgName"
        case description = "description"
    }
}

struct ModelResponse: Codable {
    var status: String
    var models: [Model]
}

class controllerGetModelInfo {
    static func fetchModelInfo(hotspotID: String, completion: @escaping (Result<[Model], Error>) -> Void) {
        guard let url = URL(string: "http://localhost:8000/api/modelInfo.php") else { return }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
        let bodyData = "HotSpotID=\(hotspotID)"
        request.httpBody = bodyData.data(using: .utf8)

        let task = URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }

            guard let data = data else { return }
            do {
                let jsonResponse = try JSONDecoder().decode(ModelResponse.self, from: data)
                if jsonResponse.status == "success" {
                    completion(.success(jsonResponse.models))
                } else {
                    let error = NSError(domain: "", code: 0, userInfo: [NSLocalizedDescriptionKey: jsonResponse.status])
                    completion(.failure(error))
                }
            } catch {
                completion(.failure(error))
            }
        }
        task.resume()
    }
}


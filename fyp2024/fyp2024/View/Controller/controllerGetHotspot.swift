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
        // Load local data first
        loadLocalHotSpotData { result in
            switch result {
            case .success(let localHotSpots):
                completion(.success(localHotSpots))
            case .failure:
                break
            }
            
            guard let url = URL(string: "http://\(ApiConfig.shared.baseURL):8000/api/hot/spot.php") else { return }
            
            let task = URLSession.shared.dataTask(with: url) { data, response, error in
                if let error = error {
                    return
                }
                
                guard let data = data else {
                    return
                }
                
                do {
                    let jsonResponse = try JSONDecoder().decode(HotSpotResponse.self, from: data)
                    
                    jsonResponse.data.forEach { hotSpot in
                        downloadImage(imageName: hotSpot.coverImage)
                    }
                    
                    completion(.success(jsonResponse.data))
                } catch {
                    return
                }
            }
            task.resume()
        }
    }
    
    private static func loadLocalHotSpotData(completion: @escaping (Result<[HotSpot], Error>) -> Void) {
        do {
            let documentsDirectory = try FileManager.default.url(for: .documentDirectory,
                                                                in: .userDomainMask,
                                                                appropriateFor: nil,
                                                                create: false)
            
            let fileURL = documentsDirectory.appendingPathComponent("hotSpot.json")
            
            guard FileManager.default.fileExists(atPath: fileURL.path) else {
                let error = NSError(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: "Local hotSpot.json file not found"])
                completion(.failure(error))
                return
            }
            
            let data = try Data(contentsOf: fileURL)
            let jsonResponse = try JSONDecoder().decode(HotSpotResponse.self, from: data)
            completion(.success(jsonResponse.data))
        } catch {
            completion(.failure(error))
        }
    }
    
    //Download hotspot coverImg
    private static func downloadImage(imageName: String) {
        let imageURLString = "http://\(ApiConfig.shared.baseURL):8000/uploads/HotSpot/\(imageName)"
        guard let imageURL = URL(string: imageURLString) else { return }
        
        let fileManager = FileManager.default
        guard let documentsDirectory = try? fileManager.url(for: .documentDirectory,
                                                          in: .userDomainMask,
                                                          appropriateFor: nil,
                                                          create: true) else { return }
        
        let hotSpotImgDirectory = documentsDirectory.appendingPathComponent("HotSpotImg")
        
        do {
            if !fileManager.fileExists(atPath: hotSpotImgDirectory.path) {
                try fileManager.createDirectory(at: hotSpotImgDirectory,
                                             withIntermediateDirectories: true,
                                             attributes: nil)
            }
            
            let imageTask = URLSession.shared.dataTask(with: imageURL) { (imageData, response, error) in
                if let error = error {
                    print("Error downloading image: \(error)")
                    return
                }
                
                guard let imageData = imageData else {
                    print("No image data returned")
                    return
                }
                
                // Save the image
                let imagePath = hotSpotImgDirectory.appendingPathComponent(imageName)
                do {
                    try imageData.write(to: imagePath)
                } catch {
                    print("Error saving image: \(error)")
                }
            }
            
            imageTask.resume()
            
        } catch {
            print("Error creating directory: \(error)")
        }
    }
}

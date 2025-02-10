//
//  controllerDownloadFile.swift
//  fyp2024
//
//  Created by Delta Lamda on 10/2/2025.
//
//import Foundation
//
//
//func downloadFile(from urlString: String, completion: @escaping (URL?) -> Void) {
//    guard let url = URL(string: urlString) else { 
//        print("Invalid URL")
//        completion(nil)
//        return 
//    }
//    
//    let task = URLSession.shared.downloadTask(with: url) { localURL, response, error in
//        if let localURL = localURL {
//            do {
//                let documentsURL = try FileManager.default.url(for: .documentDirectory, in: .userDomainMask, appropriateFor: nil, create: false)
//                let savedURL = documentsURL.appendingPathComponent(url.lastPathComponent)
//                
//                // Remove the existing file if it exists
//                if FileManager.default.fileExists(atPath: savedURL.path) {
//                    try FileManager.default.removeItem(at: savedURL)
//                }
//                
//                try FileManager.default.moveItem(at: localURL, to: savedURL)
//                print("File saved to: \(savedURL)")
//                completion(savedURL)
//            } catch {
//                print("File error: \(error)")
//                completion(nil)
//            }
//        } else {
//            print("Download error: \(error?.localizedDescription ?? "Unknown error")")
//            completion(nil)
//        }
//    }
//    task.resume()
//}

//
//  controllerDownloadFile.swift
//  fyp2024
//
//  Created by Delta Lamda on 10/2/2025.
//
import Foundation


func downloadFile(from urlString: String) {
    guard let url = URL(string: urlString) else { return }
    
    let task = URLSession.shared.downloadTask(with: url) { localURL, response, error in
        if let localURL = localURL {
            do {
                let documentsURL = try FileManager.default.url(for: .documentDirectory, in: .userDomainMask, appropriateFor: nil, create: false)
                let savedURL = documentsURL.appendingPathComponent(url.lastPathComponent)
                try FileManager.default.moveItem(at: localURL, to: savedURL)
                print("File saved to: \(savedURL)")
            } catch {
                print("File error: \(error)")
            }
        }
    }
    task.resume()
}

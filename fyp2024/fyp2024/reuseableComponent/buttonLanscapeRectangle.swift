//
//  buttonLanscapeRectangle.swift
//  fyp2024
//
//  Created by Delta Lamda on 15/1/2025.
//

import SwiftUI
import Foundation

struct buttonLanscapeRectangle: View {
    var image: String
    
    var body: some View {
        if let localImage = loadLocalImage(named: image) {
            // From local
            localImage
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 150, height: 200)
                .cornerRadius(15)
        } else if let url = URL(string: "http://\(ApiConfig.shared.baseURL):8000/uploads/HotSp/ot/\(image)") {
            AsyncImage(url: url) { phase in
                switch phase {
                case .success(let image):
                    // From internet
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: 150, height: 200)
                        .cornerRadius(15)
                case .failure:
                    ProgressView()
                case .empty:
                    ProgressView()
                @unknown default:
                    ProgressView()
                }
            }
        } else {
            ProgressView()
        }
    }
    
    func loadLocalImage(named imageName: String) -> Image? {
        let fileManager = FileManager.default
        guard let documentsDirectory = try? fileManager.url(for: .documentDirectory, in: .userDomainMask, appropriateFor: nil, create: false) else {
            return nil
        }
        let hotSpotFolder = documentsDirectory.appendingPathComponent("HotSpotImg")
        let fileURL = hotSpotFolder.appendingPathComponent(imageName)
        
        // Check if file exists and load it
        if fileManager.fileExists(atPath: fileURL.path) {
            if let uiImage = UIImage(contentsOfFile: fileURL.path) {
                return Image(uiImage: uiImage)
            }
        }
        
        return nil
    }

}

#Preview {
    buttonLanscapeRectangle(image : "H00001_2.jpg")
}

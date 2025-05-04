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
        if let url = URL(string: "http://\(ApiConfig.shared.baseURL):8000/uploads/HotSpot/\(image)") {
                    AsyncImage(url: url) { image in
                        image.resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(width: 150, height: 200)
                            .cornerRadius(15)
                    } placeholder: {
                        ProgressView()
                    }
                }

    }
}

#Preview {
    buttonLanscapeRectangle(image : "H00001_2.jpg")
}


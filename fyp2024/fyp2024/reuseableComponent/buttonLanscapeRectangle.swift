//
//  buttonLanscapeRectangle.swift
//  fyp2024
//
//  Created by Delta Lamda on 15/1/2025.
//

import SwiftUI

struct buttonLanscapeRectangle: View {
    var image: String
//    var destination : String
    var body: some View {
            Image(image)
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 150, height: 200)
                .cornerRadius(15)

    }
}

#Preview {
    buttonLanscapeRectangle(image : "imageTaiKwun")
}

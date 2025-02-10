//
//  testGrabData.swift
//  fyp2024
//
//  Created by Delta Lamda on 9/2/2025.
//

import Foundation
import SwiftUI


struct testGrabData: View {
    @State private var data: [HotSpot] = []
    @State private var error: Error?

    var body: some View {
        VStack {
            if let error = error {
                Text("Error: \(error.localizedDescription)")
            } else {
                List(data) { item in
                    VStack(alignment: .leading) {
                        Text(item.name)
                            .font(.headline)
                        Text(item.description)
                            .font(.subheadline)
                            .lineLimit(3)
                        if let url = URL(string: "http://\(ApiConfig.shared.baseURL):8000/uploads/HotSpot/\(item.coverImage)") {
                            AsyncImage(url: url) { image in
                                image.resizable()
                            } placeholder: {
                                ProgressView()
                            }
                            .frame(width: 100, height: 100)
                        }
                    }
                    .padding(.vertical, 8)
                }
            }
        }
        .onAppear {
            controllerGetHotspot.fetchData { result in
                switch result {
                case .success(let data):
                    self.data = data
                case .failure(let error):
                    self.error = error
                }
            }
        }
    }
}


#Preview {
    testGrabData()
}

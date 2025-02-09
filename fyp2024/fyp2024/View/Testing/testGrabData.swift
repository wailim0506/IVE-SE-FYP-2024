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
    @State private var models: [Model] = []
    @State private var error: Error?

    var body: some View {
        VStack {
            if let error = error {
                Text("Error: \(error.localizedDescription)")
            } else {
//                List(models) { item in
//                    VStack(alignment: .leading) {
//                        Text(item.modelName)
//                            .font(.headline)
//                        Text(item.description)
//                            .font(.subheadline)
//                            .lineLimit(3)
//                        if let url = URL(string: "http://localhost:8000/uploads/HotSpot/\(item.coverImage)") {
//                            AsyncImage(url: url) { image in
//                                image.resizable()
//                            } placeholder: {
//                                ProgressView()
//                            }
//                            .frame(width: 100, height: 100)
//                        }
//                    }
//                    .padding(.vertical, 8)
//                }
            }
        }
        .onAppear {
            controllerGetModelInfo.fetchModelInfo(hotspotID: "H00007") { result in
                switch result {
                case .success(let models):
                    self.models = models
                case .failure(let error):
                    self.error = error
                }
            }
//            controllerGetHotspot.fetchData { result in
//                switch result {
//                case .success(let data):
//                    self.data = data
//                case .failure(let error):
//                    self.error = error
//                }
//            }
        }
    }
}


#Preview {
    testGrabData()
}

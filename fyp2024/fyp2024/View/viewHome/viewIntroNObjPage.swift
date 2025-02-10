//
//  viewIntroNObjPage.swift
//  fyp2024
//
//  Created by Delta Lamda on 15/1/2025.
//

import SwiftUI

struct viewIntroNObjPage: View {
    var name: String
    var image: String
    var description: String
    var hotspotId: String
    
    @State private var models: [Model] = []
    @State private var error: Error?
    
    var body: some View {
        ScrollView {
            VStack {
                HStack {
                    Text(name)
                        .font(.title)
                        .foregroundStyle(.primary)
                        .multilineTextAlignment(.leading)
                        .padding(.vertical, 8.0)
                        .padding(.leading, 16.0)
                    
                    Spacer()
                }
                
                if let url = URL(string: "http://localhost:8000/uploads/HotSpot/\(image)") {
                    AsyncImage(url: url) { image in
                        image.resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(width: 410, height: 240)
                    } placeholder: {
                        ProgressView()
                    }
                }
                
                Text(description)
                    .font(.subheadline)
                    .foregroundStyle(Color.gray)
                    .multilineTextAlignment(.leading)
                    .frame(alignment: .bottom)
                
                if let error = error {
                    Text("Error: \(error.localizedDescription)")
                } else {
                    
                    ForEach(models) { model in
                        viewDownload3dObj(name: model.modelName, image: model.previewImgName, description: model.description, downloadLink: model.modelFileName)
                            .padding(24)
                    }

                }
//                viewDownload3dObj(name: "tset", image: "testing", description: "testing", downloadLink: "jumbo_ship_day.glb")
                
                Spacer()
            }
            .onAppear {
                controllerGetModelInfo.fetchModelInfo(hotspotID: hotspotId) { result in
                    switch result {
                    case .success(let models):
                        self.models = models
                    case .failure(let error):
                        self.error = error
                    }
                }
            }
        }
    }
}

#Preview {
    viewIntroNObjPage(name: "Hong Kong Disneyland", image: "H00001_2.jpg", description: "testing 123", hotspotId: "H00006")
}

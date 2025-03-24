//
//  viewIntroNObjPage.swift
//  fyp2024
//
//  Created by Delta Lamda on 15/1/2025.
//

import SwiftUI

struct viewIntroNObjPage: View {
    @EnvironmentObject var locManager: controllerLocation
    var name: String
    var image: String
    var description: String
    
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
                
                if let url = URL(string: "http://\(ApiConfig.shared.baseURL):8000/uploads/HotSpot/\(image)") {
                    AsyncImage(url: url) { image in
                        image.resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(width: 410, height: 240)
                    } placeholder: {
                        ProgressView()
                    }
                }
                
                Text(cleanHTML(from: description))
                    .font(.subheadline)
                    .foregroundStyle(Color.gray)
                    .multilineTextAlignment(.leading)
                    .frame(alignment: .bottom)
                    .padding(EdgeInsets(top: 10, leading: 15, bottom: 20, trailing: 10))
                
                if let error = error {
                    Text("Error: \(error.localizedDescription)")
                } else {
                    ForEach(models) { model in
                        viewDownload3dObj(name: model.modelName, img: model.previewImgName, description: model.description, downloadLink: model.modelFileName, modelId: model.id)
                            .environmentObject(locManager)
                    }
                }
                
                Spacer()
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
            }
        }
    }
    
    func cleanHTML(from htmlString: String) -> String {
        let cleanedString = htmlString.replacingOccurrences(of: "<br />", with: "")
        return cleanedString
    }
}

#Preview {
    viewIntroNObjPage(name: "Hong Kong Disneyland", image: "H00001_2.jpg", description: "testing 123")
}

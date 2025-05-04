//
//  viewIntroNObjPage.swift
//  fyp2024
//
//  Created by Delta Lamda on 15/1/2025.
//

import SwiftUI
import AVFoundation

struct viewIntroNObjPage: View {
    @EnvironmentObject var locManager: controllerLocation
    var name: String
    var image: String
    var description: String
    var hotSpotID: String
    
    private let speechSynthesizer = AVSpeechSynthesizer()
    
    @State private var models: [Model] = []
    @State private var error: Error?
    @State private var isSpeaking: Bool = false
    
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
                .padding(.bottom, 16.0)
                
                let urlString = "http://\(ApiConfig.shared.baseURL):8000/uploads/HotSpot/\(image)"
                if let url = URL(string: urlString) {
                    AsyncImage(url: url) { phase in
                        switch phase {
                        case .success(let image):
                            image
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                                .frame(width: 410, height: 240)
                        case .failure:
                            // Fallback to local image
                            if let localImage = loadLocalImage(named: image) {
                                localImage
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                                    .frame(width: 410, height: 240)
                            } else {
                                // Show placeholder if local image also fails
                                ProgressView()
                            }
                        case .empty:
                            ProgressView()
                        @unknown default:
                            ProgressView()
                        }
                    }
                }
                
                HStack {
                    Text("Text to Speech")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                    
                    Button(action: {
                        TTS()
                    }) {
                        Image(systemName: isSpeaking ? "stop.circle" : "play.circle")
                            .font(.title2)
                            .foregroundColor(.blue)
                    }
                    
                    Spacer()
                }
                .padding(.top, 20)
                .padding(.leading, 15)
                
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
                controllerGetModelInfo.fetchModelInfo(hotspotID: hotSpotID) { result in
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
    
    func TTS() {
        if isSpeaking {
            speechSynthesizer.stopSpeaking(at: .immediate)
            isSpeaking = false
        } else {
            let utterance = AVSpeechUtterance(string: cleanHTML(from: description))
            utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
            utterance.rate = 0.5 // Adjust speed (0.1 - 1.0)
            speechSynthesizer.speak(utterance)
            isSpeaking = true
        }
    }
}

#Preview {
    viewIntroNObjPage(name: "Hong Kong Disneyland", image: "H00001_2.jpg", description: "testing 123", hotSpotID: "null")
}

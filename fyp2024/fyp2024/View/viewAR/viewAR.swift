//
//  viewAR.swift
//  fyp2024
//
//  Created by HwH on 1/22/25.
//

import SwiftUI

struct viewAR: View {
    @Environment(\.presentationMode) var presentationMode
    @State private var arViewController = ARContentView()
    @State private var rotationAngle: Double = 0
    @State private var sliderValue: Double = 0.01
    @State private var isDocumentPickerPresented = false
    @State private var loadedImage: Image?
    
    var ObjectName: String
    var IMGName: String
    var mId: String
    var locManager: controllerLocation
    
    //ObjectName: Model's file name, mId: Model's Id in database
    init(ObjectName: String, IMGName: String, mId: String, locManager: controllerLocation) {
        self.ObjectName = ObjectName
        self.IMGName = IMGName
        self.mId = mId
        self.locManager = locManager
        arViewController = ARContentView(locManager: locManager)
        arViewController.setObject(name: ObjectName)
        arViewController.setModelID(mId: mId)
    }
    
    var body: some View {
        ZStack {
            Color.clear
            //ARvirew
            arViewController
                .edgesIgnoringSafeArea(.all)
            
            VStack {
                HStack {
                    Button(action: {
                        arViewController.terminateARSession() // Terminate AR session
                        presentationMode.wrappedValue.dismiss()
                    }) {
                        Image(systemName: "arrow.backward.square.fill")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 40, height: 40)
                            .foregroundColor(.indigo)
                        }
                        .padding()
                    
                    Spacer()
                }
                
                Spacer()
                
                VStack{
                    Slider(value: $sliderValue, in: 0.01...0.05, step: 0.01)
                        .onChange(of: sliderValue) { newValue in
                            sliderValueChanged(newValue)
                        }
                        .frame(width: 300, height: 0)
                        .padding()
                        .accentColor(.indigo)
                }
                
                HStack (spacing: 20){
                
                    if let image = loadedImage {
                        image
                            .resizable()
                            .cornerRadius(20)
                            .frame(width: 90, height: 90)
                            .rotationEffect(.degrees(rotationAngle))
                            .animation(.easeInOut(duration: 0.5), value: rotationAngle)
                            .onTapGesture {
                                rotationAngle += 90 // Rotate 90 degrees on tap
                            }
                    } else {
                        Text("Image not found")
                            .frame(width: 90, height: 90)
                    }
                    
                    Spacer()
                    
                    Button(action: {
                        arViewController.capScreen()
                    }) {
                        Image(systemName: "camera")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 50, height: 50)
                            .foregroundColor(.indigo)
                            .rotationEffect(.degrees(rotationAngle))
                            .animation(.easeInOut(duration: 0.5), value: rotationAngle)
                    }
                    
                    Spacer()
                    Spacer()
                    Spacer()
                    
//                    Button(action: {
//                        isDocumentPickerPresented = true
//                    }) {
//                        Image(systemName: "folder")
//                            .resizable()
//                            .scaledToFit()
//                            .frame(width: 50, height: 50)
//                            .foregroundColor(.indigo)
//                            .rotationEffect(.degrees(rotationAngle))
//                            .animation(.easeInOut(duration: 0.5), value: rotationAngle)
//                    }
//                    .fileImporter(
//                        isPresented: $isDocumentPickerPresented,
//                        allowedContentTypes: [.usdz, .init(filenameExtension: "glb")!],
//                        allowsMultipleSelection: false
//                    ) { result in
//                        switch result {
//                        case .success(let urls):
//                            if let url = urls.first {
//                                arViewController.setObject(name: url.path) // Convert URL to String
//                            }
//                        case .failure(let error):
//                            print("Failed to pick document: \(error.localizedDescription)")
//                        }
//                    }
                }
                .frame(width: 300, height: 100)
            }
        }
        .onAppear {
            loadImageFromDocuments()
        }
        .onReceive(NotificationCenter.default.publisher(for: UIDevice.orientationDidChangeNotification)) { _ in
            
            //For setting the rotation angle
            switch UIDevice.current.orientation {
            case .landscapeLeft:
                rotationAngle = 90 //landscape left
            case .landscapeRight:
                rotationAngle = -90 //landscape right
            default:
                rotationAngle = 0 //Reset
            }
        }
    }
    
    
    //If value chagne call the method and update data
    func sliderValueChanged(_ value: Double) {
        arViewController.setSize(size: value)
    }
    
    //Load image from Documents folder
    private func loadImageFromDocuments() {
        guard let documentsDirectory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first else {
            print("Error: Could not access Documents directory")
            return
        }
        
        let modelFolderURL = documentsDirectory.appendingPathComponent("model")
        let imageFolderURL = modelFolderURL.appendingPathComponent("img")
        let fileURL = imageFolderURL.appendingPathComponent(IMGName)
        
        if let uiImage = UIImage(contentsOfFile: fileURL.path) {
            loadedImage = Image(uiImage: uiImage)
        } else {
            print("Error: Could not load image from \(fileURL.path)")
        }
    }
}

#Preview {
    viewAR(ObjectName: "Null", IMGName: "Null", mId: "Null", locManager: controllerLocation())
}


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
    
    var ObjectName: String
    
    init(ObjectName: String) {
        self.ObjectName = ObjectName
        arViewController.setObject(name: ObjectName)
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
                        self.presentationMode.wrappedValue.dismiss()
                    }) {
                        Image(systemName: "chevron.backward")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 20, height: 20)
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
                
                    Image("BuildingE1")
                        .resizable()
                        .cornerRadius(20)
                        .frame(width: 90, height: 90)
                        .rotationEffect(.degrees(rotationAngle))
                        .animation(.easeInOut(duration: 0.5), value: rotationAngle)
                    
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
                    
                    Button(action: {
                        isDocumentPickerPresented = true
                    }) {
                        Image(systemName: "folder")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 50, height: 50)
                            .foregroundColor(.indigo)
                            .rotationEffect(.degrees(rotationAngle))
                            .animation(.easeInOut(duration: 0.5), value: rotationAngle)
                    }
                    .fileImporter(
                        isPresented: $isDocumentPickerPresented,
                        allowedContentTypes: [.usdz, .init(filenameExtension: "glb")!],
                        allowsMultipleSelection: false
                    ) { result in
                        switch result {
                        case .success(let urls):
                            if let url = urls.first {
                                arViewController.setObject(name: url.path) // Convert URL to String
                            }
                        case .failure(let error):
                            print("Failed to pick document: \(error.localizedDescription)")
                        }
                    }
                }
                .frame(width: 300, height: 100)
            }
        }.onReceive(NotificationCenter.default.publisher(for: UIDevice.orientationDidChangeNotification)) { _ in
            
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
}

#Preview {
    viewAR(ObjectName: "Null")
}


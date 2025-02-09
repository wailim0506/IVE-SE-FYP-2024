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
    
    private var db = databaseController()
    
    var ObjectName: String
    
    init(ObjectName: String) {
            self.ObjectName = ObjectName
        setObject() // Call the hello method upon initialization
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
                    
                    HStack{
                        Color.clear
                            .frame(width: 110, height: 110)
                            .cornerRadius(20)
                            .padding(.leading, 20)
                        
                        Button(action: {
                            arViewController.capScreen()
                        }) {
                            Image(systemName: "camera.circle.fill")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 65, height: 65)
                                .foregroundColor(.indigo)
                                .rotationEffect(.degrees(rotationAngle))
                                .animation(.easeInOut(duration: 0.5), value: rotationAngle)
                        }
                        
                        Image("BuildingE1")
                            .resizable()
                            .cornerRadius(20)
                            .frame(width: 110, height: 110)
                            .padding(20)
                            .rotationEffect(.degrees(rotationAngle))
                            .animation(.easeInOut(duration: 0.5), value: rotationAngle)
                    }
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
        db.processData(sqlStr: "SELECT * FROM `anchor`")
            .whenComplete { result in
                switch result {
                case .success(let rows):
                    print("Query succeeded. Rows: \(rows)")
                    for row in rows {
                        print(row)
                    }
                case .failure(let error):
                    print("Query failed with error: \(error)")
                }
            }
    }
    
    //Set the ObjectModel
    func setObject(){
        arViewController.setObject(name:self.ObjectName)
    }
}

#Preview {
    viewAR(ObjectName: "Null")
}


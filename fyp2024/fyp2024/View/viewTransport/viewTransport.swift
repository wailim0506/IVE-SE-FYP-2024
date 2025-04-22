//
//  viewTransport.swift
//  fyp2024
//
//  Created by Delta Lamda on 19/12/2024.
//

import SwiftUI

struct viewTransport: View {
    @State private var name = ""
    @State private var selectedSearchType: String = "bus" //bus or mtr only for now
    
    var textFieldBorder: some View {
        RoundedRectangle(cornerRadius: 20)
            .stroke(LinearGradient(gradient: Gradient(colors: [.colorLofiPink, .colorLofiBlue]), startPoint: .bottom, endPoint: .top), lineWidth: 3.5)
            .opacity(0.6)
    }
    
    var btnBorder: some View {
        RoundedRectangle(cornerRadius: 15)
            .stroke(Color.purple, lineWidth: 3.5)
            .opacity(0.6)
    }
    
    var body: some View {
        VStack{
            NavigationStack{
                Picker("Type", selection: $selectedSearchType) {
                    Text("BUS").tag("bus")
                    Text("MTR").tag("mtr")
                }
                .pickerStyle(SegmentedPickerStyle())
                .padding()
                
                if selectedSearchType == "bus" {
                                viewBusRouteList()
                            } else {
                                viewMtrEta()
                            }
            }
            
        }
    }
//    func getStationName(searchType: String){//LANGUAGE CHANGING
//        switch selectedSearchType {
//        case "bus":
//            viewBusRouteList()
//        case "mtr":
//            viewMtrEta()
//        }
//    }
}
    struct viewTransportOriginal: View {
        @State private var name = ""
        @State private var selectedSearchType: String = "bus" //bus or mtr only for now
        
        var textFieldBorder: some View {
            RoundedRectangle(cornerRadius: 20)
                .stroke(LinearGradient(gradient: Gradient(colors: [.colorLofiPink, .colorLofiBlue]), startPoint: .bottom, endPoint: .top), lineWidth: 3.5)
                .opacity(0.6)
        }
        var btnBorder: some View {
            RoundedRectangle(cornerRadius: 15)
                .stroke(Color.purple, lineWidth: 3.5)
                .opacity(0.6)
        }
        var body: some View {
            VStack{
                //here
                VStack {
                    VStack {
                        TextField("Starting Point", text: $name)
                            .padding()
                            .overlay {
                                textFieldBorder
                            }
                            .padding(.horizontal)
                        
                        TextField("Destination", text: $name)
                            .padding()
                            .overlay {
                                textFieldBorder
                            }
                            .padding(.horizontal)
                    }
                    
                    ScrollView(.horizontal, showsIndicators: true){
                        HStack{
                            
                            Button(action: {
                                // 所需執行的內容
                            }) {
                                Text("lower Price")
                                    .foregroundStyle(Color.purple)
                                    .font(.subheadline)
                                    .padding(.horizontal, 8)
                                    .padding(10)
                                    .overlay {
                                        btnBorder
                                    }
                            }
                            .padding(2)
                            
                            Button(action: {
                                // 所需執行的內容
                            }) {
                                Text("Fastest")
                                    .foregroundStyle(Color.purple)
                                    .font(.subheadline)
                                    .padding(.horizontal, 8)
                                    .padding(10)
                                    .overlay {
                                        btnBorder
                                    }
                            }
                            .padding(2)
                            
                            Spacer()
                        }
                        .padding(.top, 5)
                    }
                    .padding(.leading, 25)
                    Rectangle()  //hr
                        .foregroundStyle(Color.purple).opacity(0.2)
                        .frame(width: 500, height: 5)
                        .padding(.top, 2)
                    ScrollView {
                        viewListTransport()
                        viewListTransport()
                        viewListTransport()
                        
                    }
                    .padding(.top, 1)
                    //                .frame(maxWidth: .infinity, maxHeight: .infinity)
                    Spacer()
                }
            }.padding(.vertical, 10)
            //here
        }
    }

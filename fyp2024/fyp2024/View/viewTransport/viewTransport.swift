//
//  viewTransport.swift
//  fyp2024
//
//  Created by Delta Lamda on 19/12/2024.
//

import SwiftUI

struct viewTransport: View {
    @State private var name = ""
    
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
            VStack {
                HStack {
                    Text("Search by : ")
                        .foregroundColor(.secondary)
                        .font(.subheadline)
                        .padding(.leading, 15.0)
                        .padding(.bottom, 10.0)
                    
                    ScrollView(.horizontal, showsIndicators: false){
                        HStack{
                            Button(action: {
                                // 所需執行的內容
                            }) {
                                Text("Train")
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
                                Text("Bus")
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
                                Text("Location")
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
                        .padding(.bottom, 5)
                    }
                    .padding(5)
                    
                }

                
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
        
        

    }
}

#Preview {
    viewTransport()
}

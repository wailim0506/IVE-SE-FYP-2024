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
            .stroke(LinearGradient(gradient: Gradient(colors: [.lofiPink, .lofiBlue]), startPoint: .bottom, endPoint: .top), lineWidth: 3.5)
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
                        
                        Button(action: {
                            // 所需執行的內容
                        }) {
                            Text("Taxi")
                                .foregroundStyle(Color.purple)
                                .font(.subheadline)
                                .padding(.horizontal, 8)
                                .padding(10)
                                .overlay {
                                    btnBorder
                                }
                        }
                        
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
//                .frame(maxWidth: .infinity, maxHeight: .infinity)
                Spacer()
            }
        }.padding(.vertical, 10)
        
        

    }
}

#Preview {
    viewTransport()
}

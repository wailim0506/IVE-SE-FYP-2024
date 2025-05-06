//
//  Home.swift
//  fyp2024
//
//  Created by Delta Lamda on 17/12/2024.
//

import SwiftUI

struct viewHome: View {
    @State private var isARViewPresented = false
    @State private var navigationViewPresented = false
    @State private var viewCreatorPresented = false
    @EnvironmentObject var locManager: controllerLocation
    var body: some View {
        NavigationStack {
            VStack{
                Image("imageVictoriaHabour")
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .padding(.top, 30.0)
                    .padding(.bottom, 10)
                    .frame(width: 410, height: 60)
                
                Button(action: {
                    // 所需執行的內容
                }) {
                    HStack {
                        Text("Turn On GPS to see the nearest visual attractions")
                            .font(.subheadline)
                            .multilineTextAlignment(.leading)
                            .padding(.trailing, 100.0)
                            .padding(.leading, 10.0)
                            .foregroundStyle(Color.gray)
                        
                        
                        Image(systemName: "arrow.counterclockwise")
                            .resizable()
                            .foregroundStyle(LinearGradient(gradient: Gradient(colors: [.colorLofiPink, .colorLofiBlue]), startPoint: .top, endPoint: .bottom))
                            .frame(width: 30, height: 30)
                    }
                    .padding()
                    .overlay {
                        RoundedRectangle(cornerRadius: 15)
                            .stroke(Color.purple, lineWidth: 2.5)
                            .opacity(0.6)
                    }
                }
                .padding(.top, 105)
                .padding(.horizontal)
               
            
                HStack{
                    Rectangle()
                        .foregroundStyle(LinearGradient(gradient: Gradient(colors: [.colorLofiPink, .colorLofiBlue]), startPoint: .bottom, endPoint: .top))
                        .opacity(0.9)
                        .cornerRadius(20)
                        .frame(width: 180, height: 120)
                        .padding(.leading, 15)
                        .overlay {
                                HStack(alignment: .center) {
                                    VStack(alignment: .center, spacing: 3) {
                                        Image(systemName: "camera.filters")
                                            .foregroundStyle(Color.white)
                                            .font(Font.system(size: 50))
                                            .frame(alignment: .center)
                                        Text("AR Creator")
                                            .bold()
                                            .font(.title3)
                                            .foregroundColor(.white)
                                    }
                                }
                                .padding(.leading, 15)
                            }
                        .onTapGesture {
                            viewCreatorPresented = true
                        }
                        .fullScreenCover(isPresented: $viewCreatorPresented) {
                            ViewCreatorWrapper() // Use the wrapper with back button
                        }
                    
                    Spacer()
                    
                    Rectangle()
                        .foregroundStyle(LinearGradient(gradient: Gradient(colors: [.colorLofiPink, .colorLofiBlue]), startPoint: .bottom, endPoint: .top)).opacity(0.9)
                        .cornerRadius(20)
                        .frame(width: 180, height: 120)
                        .padding(.trailing, 15)
                        .overlay{
                            HStack(alignment: .center){
                                                VStack(alignment: .center, spacing: 3) {
                                                    Image(systemName: "safari")
                                                        .foregroundStyle(Color.white)
                                                        .font(Font.system(size: 50))
                                                        .frame(alignment: .center)
                                                            Text("AR Experience")
                                                                .bold()
                                                                .font(.title3)
                                                                .foregroundColor(.white)
                                                }
                                            }
                            .padding(.trailing, 15)
                        }
                        .onTapGesture{
                            navigationViewPresented = true
                        }
                        .fullScreenCover(isPresented: $navigationViewPresented){
                            // Replace with ViewARNavigationWrapper for AR-based navigation
                            ViewARNavigationWrapper()
                                .edgesIgnoringSafeArea(.all)
                        }
                }
                .padding(.top, 3)
                .padding(.bottom, 8)
                
                viewHotSpot()
                    .environmentObject(locManager)
                Spacer()
            }
        }
    }
}

#Preview {
    viewHome()
}

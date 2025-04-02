//
//  viewUser.swift
//  fyp2024
//
//  Created by Delta Lamda on 19/12/2024.
//

import SwiftUI

struct viewUser: View {
    
    @State private var isActive = false
    @ObservedObject var userModel = UserModel()
    
    var body: some View {
        NavigationStack {
            VStack (){
                NavigationLink {
                    viewLogin()
                } label: {
                    
                    viewLoginStatusBar()
                }
                
                
                Rectangle()
                    .cornerRadius(20)
                    .frame(width: 350, height: 80)
                    .foregroundStyle(LinearGradient(gradient: Gradient(colors: [.colorLofiPink, .colorLofiBlue]), startPoint: .bottom, endPoint: .top)).opacity(0.85)
                    .overlay{
                        HStack {
                            Image(systemName: "envelope")
                                .font(Font.system(size: 30))
                                .foregroundColor(Color.white)
                            VStack(alignment: .leading, spacing: 10) {
                                Text("Invite your friends")
                                    .bold()
                                    .font(.title3)
                                    .foregroundColor(Color.white)
                            }
                            
                            Spacer()
                            Image(systemName: "arrowshape.forward")
                                .font(Font.system(size: 20))
                                .foregroundColor(Color.white)
                            
                        }
                        .padding(.horizontal, 20.0)
                        
                    }
                
                Rectangle()  //hr
                    .cornerRadius(20)
                    .frame(width: 500, height: 8)
                    .foregroundStyle(Color.purple).opacity(0.2)
                    .padding()
                
                HStack(alignment: .top, spacing: 60){

                        NavigationLink {
                            viewHelp()
                        } label: {
                            buttonSetView(image : "questionmark.circle", size :50, description: "Help")
                        }
                        NavigationLink {
                            viewTerms()
                        } label: {
                            buttonSetView(image : "book.closed.circle", size :55, description: "Terms")
                        }
                        NavigationLink {
                            viewSetting()
                        } label: {
                            buttonSetView(image : "gear", size :50, description: "Setting")
                        }

                    
                }
                .environmentObject(userModel)
                
//                Button(action: {
//                    userModel.logout()
//                }) {
//                    Text("Logout")
//                        .foregroundStyle(Color.purple)
//                        .font(.subheadline)
//                        .padding(.horizontal, 8)
//                        .padding(10)
//                        .overlay {
//                            RoundedRectangle(cornerRadius: 15)
//                                .stroke(Color.colorLofiPink, lineWidth: 3.5)
//                                .opacity(0.8)
//                        }
//                }
                
                Spacer()
            }
            .padding(.top,20)
            
        }
    
    }
}

#Preview {
    viewUser()
}

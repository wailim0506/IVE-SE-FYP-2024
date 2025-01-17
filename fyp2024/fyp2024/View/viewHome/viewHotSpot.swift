//
//  viewHotSpot.swift
//  fyp2024
//
//  Created by Delta Lamda on 19/12/2024.
//

import SwiftUI

struct viewHotSpot: View {

    var body: some View {
        HStack{ //header
            buttonSetView(image : "flame.fill", size :35, description: "")
                .frame(width: 30, height: 30)
                .padding(.top, 18)
                .padding(.leading, -24.0)
//            Image(systemName: "flame.fill")
//                .resizable()
//                .foregroundStyle(LinearGradient(gradient: Gradient(colors: [.colorLofiPink, .colorLofiBlue]), startPoint: .top, endPoint: .bottom))
//                .frame(width: 30, height: 30)
            
            Text("HOT SPOT")
                .font(.title)
                .padding(.trailing, 140.0)
                .padding(.leading, 8.0)
        }
            ScrollView (.horizontal, showsIndicators: false) {
                HStack{
                    NavigationLink {
                        viewIntroNObjPage(name :"Victoria Habour", image : "imageVictoriaHabour")
                    } label: {
                        buttonLanscapeRectangle(image : "imageTaiKwun")
                    }
                    NavigationLink {
                        viewHelp()
                    } label: {
                        buttonLanscapeRectangle(image : "imageJumboFloatingRestaurant")
                    }
                    
                    NavigationLink {
                        viewHelp()
                    } label: {
                        buttonLanscapeRectangle(image : "imageNeonLight")
                    }
                    
                    NavigationLink {
                        viewHelp()
                    } label: {
                        buttonLanscapeRectangle(image : "imageBuddha")
                    }

                    NavigationLink {
                        viewHelp()
                    } label: {
                        buttonLanscapeRectangle(image : "imageStarFerry")
                    }
                    
                }
            }
            .padding(.top, -8)
            .padding(.horizontal, 5.0)
    }
}

#Preview {
    viewHotSpot()
}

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
//                    NavigationLink {
//                        viewIntroNObjPage(name :"Victoria Habour", image : "imageVictoriaHabour")
//                    } label: {
//                        buttonLanscapeRectangle(image : "imageJumboFloatingRestaurant")
//                    }
//                    
//                    NavigationLink {
//                        viewIntroNObjPage(name :"Victoria Habour", image : "imageVictoriaHabour")
//                    } label: {
//                        buttonLanscapeRectangle(image : "imageNeonLight")
//                    }
//                    
//                    NavigationLink {
//                        viewIntroNObjPage(name :"Victoria Habour", image : "imageVictoriaHabour")
//                    } label: {
//                        buttonLanscapeRectangle(image : "imageBuddha")
//                    }
//
//                    NavigationLink {
//                        viewIntroNObjPage(name :"Victoria Habour", image : "imageVictoriaHabour")
//                    } label: {
//                        buttonLanscapeRectangle(image : "imageStarFerry")
//                    }
                    
                }
            }
            .padding(.top, -8)
            .padding(.horizontal, 5.0)
    }
}

#Preview {
    viewHotSpot()
}

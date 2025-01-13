//
//  viewHotSpot.swift
//  fyp2024
//
//  Created by Delta Lamda on 19/12/2024.
//

import SwiftUI

struct viewHotSpot: View {
    
    var btn_pictureBox: some View {
            Button(action: {
                // 所需執行的內容
            }) {
                Image("imageBuddha")
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 150, height: 200)
                    .cornerRadius(15)
            }
            .padding(1)
        }
    
    var body: some View {
        HStack{
            Image(systemName: "flame.fill")
                .resizable()
                .foregroundStyle(LinearGradient(gradient: Gradient(colors: [.colorLofiPink, .colorLofiBlue]), startPoint: .top, endPoint: .bottom))
                .frame(width: 30, height: 30)
            
            Text("HOT SPOT")
                .font(.title)
                .padding(.trailing, 140.0)
                .padding(.leading, 10.0)
        }
        
        
        ScrollView (.horizontal, showsIndicators: false) {
            HStack{
                Image("imageTaiKwun")
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 150, height: 200)
                    .cornerRadius(15)
                
                Image("imageStarFerry")
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 150, height: 200)
                    .cornerRadius(15)
            
                
                Button(action: {
                    
                }) {
                    Image("imageBuddha")
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: 150, height: 200)
                        .cornerRadius(15)
                }
                .padding(1)
                
            }
        }
        .padding(.bottom, 10.0)
        .padding(.horizontal, 5.0)
    }
}

#Preview {
    viewHotSpot()
}

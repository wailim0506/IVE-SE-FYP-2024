//
//  viewHotSpot.swift
//  fyp2024
//
//  Created by Delta Lamda on 19/12/2024.
//

import SwiftUI

struct viewHotSpot: View {
    var body: some View {
        HStack{
            Image(systemName: "flame.fill")
                .resizable()
                .foregroundStyle(LinearGradient(gradient: Gradient(colors: [.lofiPink, .lofiBlue]), startPoint: .top, endPoint: .bottom))
                .frame(width: 30, height: 30)
            
            Text("HOT SPOT")
                .font(.title)
                .multilineTextAlignment(.leading)
                .padding(.trailing, 140.0)
                .padding(.leading, 10.0)
        }
        
        
        ScrollView (.horizontal, showsIndicators: false) {
            HStack{
                Image("taiKwun")
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 150, height: 200)
                    .cornerRadius(15)
                Image("starFerry")
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 150, height: 200)
                    .cornerRadius(15)
                Image("Buddha")
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 150, height: 200)
                    .cornerRadius(15)
            }
        }
        .padding(.bottom, 10.0)
        .padding(.horizontal, 5.0)
    }
}

#Preview {
    viewHotSpot()
}

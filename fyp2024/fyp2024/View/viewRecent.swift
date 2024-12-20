//
//  viewRecent.swift
//  fyp2024
//
//  Created by Delta Lamda on 19/12/2024.
//

import SwiftUI

struct viewRecent: View {
    var body: some View {
        VStack{
            
            ZStack {
                Rectangle()
                    .fill()
                    .frame(height: 85)
                    .foregroundStyle(Color.white)
                HStack{
                    Image(systemName: "clock.fill")
                        .resizable()
                        .foregroundStyle(LinearGradient(gradient: Gradient(colors: [.lofiPink, .lofiBlue]), startPoint: .top, endPoint: .bottom))
                        .frame(width: 30, height: 30)
                    
                    Text("Activity")
                        .font(.title)
                        .multilineTextAlignment(.leading)
                        .padding([.top, .bottom], 10.0)
                        .padding(.trailing, 160.0)
                        .padding(.leading, 10.0)
                }
                
                
                
                
            }
            
            ScrollView(.vertical, showsIndicators: false){
                viewActivityRecord()
            }
            .scrollClipDisabled()
            .padding(.top, 20.0)

        }
    }
}

#Preview {
    viewRecent()
}

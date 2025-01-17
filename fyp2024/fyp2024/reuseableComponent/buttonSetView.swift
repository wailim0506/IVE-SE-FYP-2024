//
//  buttonSetView.swift
//  fyp2024
//
//  Created by Delta Lamda on 15/1/2025.
//

import SwiftUI

struct buttonSetView: View {
    //paramneter of this view(can perceive it as an object)
    var image : String
    var size : CGFloat
    var description : String
    
    var body: some View {
        
        VStack(alignment: .center, spacing: 1) {
            Image(systemName: image)
                .foregroundStyle(LinearGradient(gradient: Gradient(colors: [.colorLofiPink, .colorLofiBlue]), startPoint: .top, endPoint: .bottom))
                .font(Font.system(size: size))
                .frame(alignment: .center)
                
            
            Text(description)
                .font(.body)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.top, 6.0)
        }
        
    }
}

#Preview {
    buttonSetView(image : "questionmark.circle", size :50, description: "Setting")
}

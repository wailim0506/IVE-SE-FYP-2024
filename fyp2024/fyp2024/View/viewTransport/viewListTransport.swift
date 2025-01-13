//
//  viewListTransport.swift
//  fyp2024
//
//  Created by Delta Lamda on 19/12/2024.
//

import SwiftUI

struct viewListTransport: View {
    var body: some View {
        VStack (alignment: .leading){
            HStack {
                HStack {
                    Text("16:00")
                        .bold()
                        .font(.title)
                        .foregroundColor(Color.black)
                    
                    Image(systemName: "arrowtriangle.forward.fill")
                        .font(Font.system(size: 10))
                        .foregroundColor(Color.black)
                    
                    Text("16:15")
                        .bold()
                        .font(.title)
                        .foregroundColor(Color.black)
                }
                
                Spacer()
                Image(systemName: "arrowshape.forward")
                    .font(Font.system(size: 20))
                    .foregroundColor(Color.black)
                
            }
            HStack {
                Text("   25 mins")
                    .bold()
                    .font(.headline)
                    .foregroundColor(Color.secondary)

                
                Text("$66.6")
                    .bold()
                    .font(.headline)
                    .foregroundColor(Color.secondary)

            }
            HStack {
                Text("   屯馬線")
                    .bold()
                    .font(.headline)
                    .foregroundColor(Color.secondary)
                
                Image(systemName: "arrowshape.forward")
                    .font(Font.system(size: 20))
                    .foregroundColor(Color.black)
                
                Text("89")
                    .bold()
                    .font(.headline)
                    .foregroundColor(Color.secondary)
                
                Image(systemName: "arrowshape.forward")
                    .font(Font.system(size: 20))
                    .foregroundColor(Color.black)
                
                Image(systemName: "figure.walk")
                    .font(Font.system(size: 20))
                    .foregroundColor(Color.black)

            }
            
        }
        .padding()
        Rectangle()  //hr
            .foregroundStyle(Color.purple).opacity(0.1)
            .frame(width: 350, height: 3)
    }
}

#Preview {
    viewListTransport()
}

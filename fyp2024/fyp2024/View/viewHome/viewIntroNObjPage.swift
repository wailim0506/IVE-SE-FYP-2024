//
//  viewIntroNObjPage.swift
//  fyp2024
//
//  Created by Delta Lamda on 15/1/2025.
//

import SwiftUI

struct viewIntroNObjPage: View {
    var name: String
    var image: String
    
    var body: some View {
        ScrollView{
            VStack{
                Text(name)
                    .font(.title)
                    .foregroundStyle(.primary)
                    .multilineTextAlignment(.leading)
                    .padding(.vertical, 8.0)
                    .padding(.trailing, 180.0)
                    .padding(.leading, 10.0)

                Image(image)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 410, height: 240)
                
                Text("This is template paragraph introducing the object. sdjkfhasdjkdfhkasdjhf i ashf hate sajgklasjglasjg coding jsadhfjksdahfdjkshfkjsdhfkjsdhfkjsdhfjkasdhkjfhsdjkfh wefsaf")
                    .font(.subheadline)
                    .foregroundStyle(Color.gray)
                    .multilineTextAlignment(.leading)
                    .frame(alignment: .bottom)
                List{
                    viewDownload3dObj(name: "Fing Long Long", image: "imageVictoriaHabour", description: "panda economy")
                    viewDownload3dObj(name: "Fing Long Long", image: "imageVictoriaHabour", description: "panda economy")
                    viewDownload3dObj(name: "Fing Long Long", image: "imageVictoriaHabour", description: "panda economy")
                    
                }
                .padding(1)
                .frame(width: 400, height: 800)
                .foregroundStyle(Color.black)
                
                Spacer()
            }
        }

    }
}


#Preview {
    viewIntroNObjPage(name :"Victoria Habour", image : "imageVictoriaHabour")
}

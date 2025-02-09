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
    var description: String
    
    var body: some View {
        ScrollView{
            VStack{
                HStack {
                    Text(name)
                        .font(.title)
                        .foregroundStyle(.primary)
                        .multilineTextAlignment(.leading)
                        .padding(.vertical, 8.0)
                        .padding(.leading, 16.0)
                    
                    Spacer()
                }
                
                if let url = URL(string: "http://localhost:8000/uploads/HotSpot/\(image)") {
                            AsyncImage(url: url) { image in
                                image.resizable()
                                    .aspectRatio(contentMode: .fill)
                                    .frame(width: 410, height: 240)
                            } placeholder: {
                                ProgressView()
                            }
                        }
                
                Text(description)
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
    viewIntroNObjPage(name :"Hong Kong Disnyland", image : "H00001_2.jpg", description: "testing 123")
}

//
//  list3dObjDownload.swift
//  fyp2024
//
//  Created by Delta Lamda on 16/1/2025.
//

import SwiftUI

struct viewDownload3dObj: View {
    var name: String
    var image: String
    var description: String
    var downloadLink: String
    
    var body: some View {
        if let url = URL(string: "http://localhost:8000/uploads/Model/Preview/\(image)") {
            AsyncImage(url: url) { image in
                
                RoundedRectangle(cornerRadius: 10)
                    .foregroundStyle(Color.gray.opacity(0.2))
                    .opacity(0.9)
                    .frame(width: 380, height: 100)
                    .padding()
                    .overlay{
                        
                        HStack {
                            image.resizable()
                                .frame(width: 85, height: 85)
                                .clipShape(Rectangle())
                                .cornerRadius(CGFloat(8))
                            
                            Spacer()
                            
                            VStack(alignment: .trailing, spacing: 3) {
                                Text(name)
                                    .foregroundStyle(.primary)
                                    .font(.title2)
                                Text(description)
                                    .foregroundStyle(.secondary)
                                    .font(.headline)
                                
                                Button(action: {
                                    downloadFile(from: "http://localhost:8000/uploads/Model/Model\(downloadLink)")
                                }) {
                                    RoundedRectangle(cornerRadius: 10)
                                        .foregroundStyle(Color.colorDarkLofiPink)
                                        .opacity(0.9)
                                        .frame(width: 120, height: 30)
                                        .overlay {
                                            HStack {
                                                Text("Download")
                                                    .foregroundStyle(Color.white)
                                                    .font(.subheadline)
                                                
                                                Image(systemName: "arrow.down.circle")
                                                    .resizable()
                                                    .foregroundStyle(Color.white)
                                                    .frame(width: 20, height: 20)
                                            }
                                        }
                                    
                                }
                                
                            }
                        }
                        .padding(16)

                    }
            } placeholder: {
                ProgressView()
            }
        }
    }
}

#Preview {
    viewDownload3dObj(name:"123", image:"JumboFloatingRestaurant.jpg", description:"123", downloadLink: "jumbo_ship_day.glb")
}

//
//  viewHotSpot.swift
//  fyp2024
//
//  Created by Delta Lamda on 19/12/2024.
//

import SwiftUI
import Foundation

struct viewHotSpot: View {
    
    @State private var data: [HotSpot] = []
    @State private var error: Error?
    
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
                if let error = error {
                    Text("Error: \(error.localizedDescription)")
                } else {
                    HStack{
                        //for bug fixing 
                        NavigationLink {
                            viewIntroNObjPage(name : "Test", image : "H00006_2.jpg", description : "item.description", hotspotId: "H00007" )
                        } label: {
                            buttonLanscapeRectangle(image : "H00006_2.jpg")
                        }
                        
                        ForEach(data) { item in
                            NavigationLink {
                                viewIntroNObjPage(name : item.name, image : item.coverImage, description : item.description, hotspotId: item.id )
                            } label: {
                                buttonLanscapeRectangle(image : item.coverImage)
                            }
                            .padding(.vertical, 8)
                        }

                    }
                   
                    
                }
            }
            
        }
        .task {
            controllerGetHotspot.fetchData { result in
                switch result {
                case .success(let data):
                    self.data = data
                case .failure(let error):
                    self.error = error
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

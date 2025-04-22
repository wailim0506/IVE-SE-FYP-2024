//
//  Map.swift
//  fyp2024
//
//  Created by Delta Lamda on 17/12/2024.
//

import SwiftUI
import MapKit

struct viewDiscover: View {
    @State private var name = ""
    @State private var text = ""
    var buttonBorderShape: some View {
            Circle()
            .fill(Color.white)
            .stroke(LinearGradient(gradient: Gradient(colors: [.colorLofiPink, .colorLofiBlue]), startPoint: .bottom, endPoint: .top), lineWidth: 3.5)
                .opacity(0.9)
                .frame(width: 70, height: 70)
        }
    
    var body: some View {
        ZStack{
            HotspotMapView()
            
            VStack{
                ViewTextField(width: 350, hintText:  "Enter to Search" , text: $text)
                    .padding(.horizontal)
                    .padding(.top, 8)
                Spacer()
                HStack{
                    Spacer()
                    buttonBorderShape
                        .overlay{
                            Image(systemName: "location")
                                .foregroundStyle(Color.purple)
                                .font(Font.system(size: 30))
                                .frame(alignment: .center)
    
                        }
                            .padding(.trailing, 20)
                            .padding(.bottom, 20)
                            .onTapGesture {
                                //show user location (??)
                            }
                        
                }
            }
        }
    }
    
    private var region: MKCoordinateRegion {
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 22.390_883, longitude: 114.198_002),
            span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
        )
    }
}

#Preview {
    viewDiscover()
}

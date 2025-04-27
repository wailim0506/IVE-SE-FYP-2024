//
//  ContentView.swift
//  fyp2024
//
//  Created by Delta Lamda on 15/12/2024.
//

import SwiftUI
import UIKit
import GoogleMaps

struct ContentView: View {
    @EnvironmentObject var userModel: UserModel
    @EnvironmentObject var locManager: controllerLocation


    //get the device width
    // width * 0.8
    var body: some View {
//        MapViewWrapper()
//            .frame(height:300)
        TabView{
            viewDiscover()
                .tabItem(){
                    Image(systemName: "location.magnifyingglass").font(.title)
                    Text("Discover")
                }
            viewRecent()
                .tabItem(){
                    Image(systemName: "clock.arrow.trianglehead.counterclockwise.rotate.90").font(.title)
                    Text("Recent")
                }
            viewHome()
                .tabItem(){
                    Image(systemName: "camera.viewfinder").font(.title)
                    Text("Home")
                }
            viewTransport()
                .tabItem(){
                    Image(systemName: "cablecar.fill").font(.title)
                    Text("Transport")
                }
            viewUser()
                .tabItem(){
                    Image(systemName: "person.circle.fill").font(.title)
                    Text("User")
                }

        }
        .environmentObject(userModel) // Ensure the environment object is available to all child views
        .environmentObject(locManager)
        .accentColor(.colorLofiPink)
        
    }
}

#Preview {
    ContentView()
}


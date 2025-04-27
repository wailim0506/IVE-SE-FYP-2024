//
//  fyp2024App.swift
//  fyp2024
//
//  Created by Delta Lamda on 15/12/2024.
//

import SwiftUI
import GoogleNavigation
import GooglePlaces
import GoogleMaps

@main
struct fyp2024App: App {
    init(){
        //AIzaSyD2WnjPkgjnsAiPpvoBa7kA6bfcktDxyB0 test
        //AIzaSyDcAvzEYUcByG9DFSflyE6jsbmplelEZ_Y will
        GMSServices.provideAPIKey("AIzaSyDcAvzEYUcByG9DFSflyE6jsbmplelEZ_Y")
        GMSPlacesClient.provideAPIKey("AIzaSyDcAvzEYUcByG9DFSflyE6jsbmplelEZ_Y")
    }
    @StateObject private var userModel = UserModel()
    private var locManager = controllerLocation()

    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(userModel)
                .environmentObject(locManager)
                .preferredColorScheme(userModel.isDarkMode ? .dark : .light)
        }
    }
}
 

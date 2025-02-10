//
//  fyp2024App.swift
//  fyp2024
//
//  Created by Delta Lamda on 15/12/2024.
//

import SwiftUI

@main
struct fyp2024App: App {
    @StateObject private var userModel = UserModel()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(userModel)
        }
    }
}

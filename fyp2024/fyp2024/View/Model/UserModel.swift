//
//  UserModel.swift
//  fyp2024
//
//  Created by Delta Lamda on 10/2/2025.
//

import Foundation
import Combine
import SwiftUI

class UserModel: ObservableObject {
    @Published var isLoggedIn: Bool = false
    @Published var username: String = ""
    @Published var isDarkMode: Bool {
        didSet {
            UserDefaults.standard.set(isDarkMode, forKey: "isDarkMode")
            UIApplication.shared.windows.first?.overrideUserInterfaceStyle = isDarkMode ? .dark : .light
        }
    }

    init() {
        self.isDarkMode = UserDefaults.standard.bool(forKey: "isDarkMode")
    }
    
    // Add other user properties as needed

    func login(username: String) {
        self.updateLoginStatus(isLoggedIn: true, username: username)
    }

    func logout() {
        self.updateLoginStatus(isLoggedIn: false, username: "")
    }
    
    func updateLoginStatus(isLoggedIn: Bool, username: String) {
        DispatchQueue.main.async {
            self.isLoggedIn = isLoggedIn
            self.username = username
        }
    }
    
    func getAccStatus() -> Bool {
        return isLoggedIn;
    }
    
    func connectToDatabase() {
        let serverIP = "192.168.1.100" // Replace with your local server's IP address
        let username = "your_db_username"
        let password = "your_db_password"
        let database = "your_database_name"

        // Example connection string
        let connectionString = "mysql://\(username):\(password)@\(serverIP)/\(database)"

        // Implement your database connection logic here
        // This is a placeholder for actual database connection code
        print("Connecting to database at \(connectionString)")
    }
}

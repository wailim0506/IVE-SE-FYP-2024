//
//  SceneDelegate.swift
//
//  Created by Delta Lamda on 03/05/2025.
//

import UIKit
import SwiftUI

class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?
    var appCoordinator: MainCoordinator?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        // Use SwiftUI for UI
        if let windowScene = scene as? UIWindowScene {
            let window = UIWindow(windowScene: windowScene)
            self.window = window
            
            // Use SwiftUI ContentView as the root view
            let contentView = arNavigationView()
            window.rootViewController = UIHostingController(rootView: contentView)
            window.makeKeyAndVisible()
            
            // Keep reference to our coordinator for later if needed
            appCoordinator = MainCoordinator(window: window)
        }
    }

    func sceneDidDisconnect(_ scene: UIScene) {}
    func sceneDidBecomeActive(_ scene: UIScene) {}
    func sceneWillResignActive(_ scene: UIScene) {}
    func sceneWillEnterForeground(_ scene: UIScene) {}
    func sceneDidEnterBackground(_ scene: UIScene) {}
}

//
//  StoryboardIdentifiable.swift
//  fyp2024
//
//  Created by Delta Lamda on 5/5/2025.
//

import UIKit

// MARK: - Storyboard Identifiable

protocol StoryboardIdentifiable {
    static var storyboardIdentifier: String { get }
}

// MARK: - View Controller

extension StoryboardIdentifiable where Self: UIViewController {
    
    static var storyboardIdentifier: String {
        return String(describing: self)
    }
}

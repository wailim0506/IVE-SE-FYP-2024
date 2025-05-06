//
//  AppCoordinator.swift
//  fyp2024
//
//  Created by Delta Lamda on 5/5/2025.
//

import Foundation

protocol AppCoordinator: Coordinator {
    var delegate: ControllerCoordinatorDelegate? { get set }
    var childCoordinators: [ControllerCoordinator] { get set }
}

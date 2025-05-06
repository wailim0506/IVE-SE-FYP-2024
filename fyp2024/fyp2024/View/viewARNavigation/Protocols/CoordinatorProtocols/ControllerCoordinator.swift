//
//  ControllerCoordinator.swift
//  fyp2024
//
//  Created by Delta Lamda on 5/5/2025.
//

import UIKit

typealias RootController = UIViewController & Controller

protocol ControllerCoordinator: Coordinator {
    var window: UIWindow { get set }
    var rootController: RootController! { get }
    var delegate: ControllerCoordinatorDelegate? { get set }
}

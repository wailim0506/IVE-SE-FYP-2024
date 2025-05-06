//
//  StartControllerCoordinator.swift
//  fyp2024
//
//  Created by Delta Lamda on 5/5/2025.
//

import UIKit
import MapKit

final class StartControllerCoordinator: ControllerCoordinator {
    
    var window: UIWindow
    
    var rootController: RootController!
    
    weak var delegate: ControllerCoordinatorDelegate?
    
    private var navigationController: UINavigationController {
        return UINavigationController(rootViewController: rootController)
    }
    
    var type: ControllerType {
        didSet {
            if let storyboard = try? UIStoryboard(.start) {
                if let viewController: StartViewController = try? storyboard.instantiateViewController() {
                    rootController = viewController
                    viewController.delegate = self
                }
            }
        }
    }
    
    init(window: UIWindow) {
        self.window = window
        type = .start
    }
    
    func start() {
        window.rootViewController = navigationController
        window.makeKeyAndVisible()
    }
}

extension StartControllerCoordinator: StartViewControllerDelegate {
    
    func startNavigation(with route: [POIAnnotation], for destination: CLLocation, and legs: [[CLLocationCoordinate2D]], and step: [MKRoute.Step]) {
        delegate?.setLocationData(for: route, with: destination, and: legs, and: step)
        delegate?.transitionCoordinator(type: .app)
    }

    
    func startNavigation(tapped: Bool) {
        delegate?.transitionCoordinator(type: .app)
    }
}

//
//  ViewController.swift
//  fyp2024
//
//  Created by Delta Lamda on 5/5/2025.
//

import UIKit
import SceneKit
import ARKit
import CoreLocation
import MapKit

class ViewController: UIViewController {
    var type: ControllerType = .nav
    weak var delegate: NavigationViewControllerDelegate?
    var locationData: LocationData!
    private var annotationColor = UIColor.systemMint
    private var updateNodes: Bool = false
    private var anchors: [ARAnchor] = []
    private var nodes: [BaseNode] = []
    private var steps: [MKRoute.Step] = []
    private var locationService = LocationService()
    internal var annotations: [POIAnnotation] = []
    internal var startingLocation: CLLocation!
    private var destinationLocation: CLLocationCoordinate2D!
    private var locations: [CLLocation] = []
    private var currentLegs: [[CLLocationCoordinate2D]] = []
    private var updatedLocations: [CLLocation] = []
    private let configuration = ARWorldTrackingConfiguration()
    private var done: Bool = false
    private var hasTriedToDisplayAR = false
    private var hasDisplayedARAnnotations = false
    
    private var locationUpdates: Int = 0 {
        didSet {
            if locationUpdates >= 4 {
                updateNodes = false
            }
        }
    }
    
    @IBOutlet weak var mapView: MKMapView! {
        didSet {
            // Configure mapView to show user location and heading
            mapView.showsUserLocation = true
            mapView.userTrackingMode = .follow
        }
    }
    @IBOutlet private var sceneView: ARSCNView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        print("AR ViewController loaded")
        print("LocationData exists: \(locationData != nil)")
        if let data = locationData {
            print("Destination: \(data.destinationLocation.coordinate)")
            print("Steps count: \(data.steps.count)")
            print("Legs count: \(data.legs.count)")
            print("Annotations count: \(data.annotations.count)")
        } else {
            print("ERROR: LocationData is nil!")
        }
        
        // Add bac programmatically since the storyboard one is missingk button programmatically since the storyboard one is missing
        addBackButton()
        
        mapView.delegate = self
        setupScene()
        setupLocationService()
        setupNavigation()
        
        // Configure map but don't override AR functionality
        configureMapForUserTracking()
    }
    
    private func addBackButton() {
        let backButton = UIButton(type: .system)
        backButton.setTitle("Back", for: .normal)
        backButton.setImage(UIImage(systemName: "arrowshape.backward.fill"), for: .normal)
        backButton.backgroundColor = UIColor.darkGray.withAlphaComponent(0.7)
        backButton.tintColor = .white
        backButton.layer.cornerRadius = 15
        backButton.addTarget(self, action: #selector(backButtonTapped), for: .touchUpInside)
        
        // Add to view
        backButton.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(backButton)
        
        // Set constraints
        NSLayoutConstraint.activate([
            backButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 12),
            backButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20),
            backButton.widthAnchor.constraint(equalToConstant: 88),
            backButton.heightAnchor.constraint(equalToConstant: 30)
        ])
        
        print("Back button added programmatically")
    }
    
//        @objc func backButtonTapped() {
//                print("Back button tapped")
//                self.dismiss(animated: true, completion: nil)
//        }
    
    private func checkAndShowARAnnotations() {
        // If no AR annotations are showing after a few seconds, try again
        if nodes.isEmpty && hasTriedToDisplayAR == false {
            print("Automatically trying to display AR annotations")
            hasTriedToDisplayAR = true
            
            if let userLocation = locationService.currentLocation {
                startingLocation = userLocation
                updatedLocations.append(userLocation)
                showARAnnotations()
            }
        }
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        // Give location services a moment to stabilize before enabling heading tracking
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) { [weak self] in
            guard let self = self else { return }
            self.mapView.setUserTrackingMode(.followWithHeading, animated: true)
        }
    }
    
    private func configureMapForUserTracking() {
        // Ensure map shows user location
        mapView.showsUserLocation = true
        
        // Start with follow mode, will transition to followWithHeading after a delay
        mapView.userTrackingMode = .follow
        
        // Make sure we receive map view delegate calls
        mapView.delegate = self
    }
}

extension ViewController: Controller {
    
    @IBAction func resetButtonTapped(_ sender: Any) {
        delegate?.reset()
    }
    
    @IBAction func backButtonTapped(_ sender: Any) {
        print("Back button tapped")
        // Dismiss this view controller
        self.dismiss(animated: true, completion: nil)
    }
    
    private func setupLocationService() {
        locationService = LocationService()
        locationService.delegate = self
    }
    
    private func setupNavigation() {
        print("Setting up AR navigation")
        if locationData != nil {
            print("Setting up navigation with \(locationData.steps.count) steps and \(locationData.legs.count) legs")
            steps.append(contentsOf: locationData.steps)
            currentLegs.append(contentsOf: locationData.legs)
            let coordinates = currentLegs.flatMap { $0 }
            print("Total coordinates: \(coordinates.count)")
            locations = coordinates.map { CLLocation(latitude: $0.latitude, longitude: $0.longitude) }
            annotations.append(contentsOf: locationData.annotations)
            destinationLocation = locationData.destinationLocation.coordinate
        } else {
            print("WARNING: locationData is nil")
        }
        done = true
        
        // Try to show AR annotations after a short delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) { [weak self] in
            self?.hasTriedToDisplayAR = true
            self?.showARAnnotations()
        }
    }
    
    private func setupScene() {
        sceneView.delegate = self
        sceneView.showsStatistics = true
        let scene = SCNScene()
        sceneView.scene = scene
        navigationController?.setNavigationBarHidden(true, animated: false)
        runSession()
    }
}

extension ViewController: MessagePresenting {
    
    // Set session configuration with compass and gravity 
    
    func runSession() {
        configuration.worldAlignment = .gravityAndHeading
        sceneView.session.run(configuration, options: [.resetTracking, .removeExistingAnchors])
    }
    
    // Render nodes when user touches screen
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        print("Screen tapped - attempting to show AR annotations")
        updateNodes = true
        hasTriedToDisplayAR = true
        
        // Force update with existing locations if we have them
        if updatedLocations.count > 0 {
            startingLocation = CLLocation.bestLocationEstimate(locations: updatedLocations)
            print("Using updated locations for startingLocation: \(String(describing: startingLocation))")
        } else if let userLocation = mapView.userLocation.location {
            // Fallback to MapKit's user location if we don't have updated locations
            startingLocation = userLocation
            updatedLocations.append(userLocation)
            print("Using MapKit user location for startingLocation: \(String(describing: startingLocation))")
        }
        
        // Check if we can show annotations and if we haven't already
        if startingLocation != nil && done {
            print("Location and data ready - displaying AR annotations")
            DispatchQueue.main.async {
                self.showARAnnotations()
            }
        } else {
            print("Can't show AR annotations yet. Starting location: \(String(describing: self.startingLocation)), Done: \(self.done)")
        }
    }
    
    // New method to centralize AR annotation display logic
    private func showARAnnotations() {
        // Only show if we have a valid starting location and haven't already shown annotations
        if startingLocation != nil && !hasDisplayedARAnnotations && done {
            print("Displaying AR annotations and anchors")
            
            // Count non-user annotations
            let nonUserAnnotationCount = mapView.annotations.filter { !($0 is MKUserLocation) }.count
            print("Current non-user annotations: \(nonUserAnnotationCount)")
            
            // Remove any existing annotations except user location
            let existingAnnotations = mapView.annotations.filter { !($0 is MKUserLocation) }
            if !existingAnnotations.isEmpty {
                mapView.removeAnnotations(existingAnnotations)
            }
            
            // Clear existing overlays
            if !mapView.overlays.isEmpty {
                mapView.removeOverlays(mapView.overlays)
            }
            
            self.centerMapInInitialCoordinates()
            self.showPointsOfInterestInMap(currentLegs: self.currentLegs)
            self.addAnnotations()
            
            // Only add AR anchors if we have valid data
            if self.steps.count > 0 {
                print("Adding \(self.steps.count) steps and \(self.locations.count) location anchors")
                self.addAnchors(steps: self.steps)
                hasDisplayedARAnnotations = true
            } else {
                print("No steps available to add AR anchors")
            }
        } else {
            var reasons = [String]()
            
            if startingLocation == nil {
                reasons.append("no starting location")
            }
            
            if hasDisplayedARAnnotations {
                reasons.append("annotations already displayed")
            }
            
            if !done {
                reasons.append("navigation setup not complete")
            }
            
            print("Cannot display AR annotations: \(reasons.joined(separator: ", "))")
        }
    }
    
    private func showPointsOfInterestInMap(currentLegs: [[CLLocationCoordinate2D]]) {
        print("Adding POIs for \(currentLegs.count) legs with \(currentLegs.flatMap { $0 }.count) total coordinates")
        
        for leg in currentLegs {
            for item in leg {
                let poi = POIAnnotation(coordinate: item, name: String(describing:item))
                self.annotations.append(poi)
                self.mapView.addAnnotation(poi)
            }
        }
    }
    
    private func addAnnotations() {
        annotations.forEach { annotation in
            guard let map = mapView else { return }
            DispatchQueue.main.async {
                if let title = annotation.title, title.hasPrefix("N") {
                    self.annotationColor = .systemPink
                } else {
                    self.annotationColor = .systemMint
                }
                map.addAnnotation(annotation)
                map.addOverlay(MKCircle(center: annotation.coordinate, radius: 0.2))
            }
        }
    }
    
    private func updateNodePosition() {
        if updateNodes {
            locationUpdates += 1
            SCNTransaction.begin()
            SCNTransaction.animationDuration = 0.5
            if updatedLocations.count > 0 {
                startingLocation = CLLocation.bestLocationEstimate(locations: updatedLocations)
                
                // If we have a starting location but no nodes shown yet, try to show them
                if startingLocation != nil && nodes.isEmpty && hasTriedToDisplayAR && done {
                    DispatchQueue.main.async {
                        self.showARAnnotations()
                    }
                }
                
                // Update existing nodes
                for baseNode in nodes {
                    let translation = MatrixHelper.transformMatrix(for: matrix_identity_float4x4, originLocation: startingLocation, location: baseNode.location)
                    let position = SCNVector3.positionFromTransform(translation)
                    let distance = baseNode.location.distance(from: startingLocation)
                    DispatchQueue.main.async {
                        let scale = 100 / Float(distance)
                        baseNode.scale = SCNVector3(x: scale, y: scale, z: scale)
                        baseNode.anchor = ARAnchor(transform: translation)
                        baseNode.position = position
                    }
                }
            }
            SCNTransaction.commit()
        }
    }
    
    // For navigation route step add sphere node
    
    private func addSphere(for step: MKRoute.Step) {
        let stepLocation = step.getLocation()
        let locationTransform = MatrixHelper.transformMatrix(for: matrix_identity_float4x4, originLocation: startingLocation, location: stepLocation)
        let stepAnchor = ARAnchor(transform: locationTransform)
        let sphere = BaseNode(title: step.instructions, location: stepLocation)
        anchors.append(stepAnchor)
        sphere.addNode(with: 0.1, and: .systemPink, and: step.instructions)
        sphere.location = stepLocation
        sphere.anchor = stepAnchor
        sceneView.session.add(anchor: stepAnchor)
        sceneView.scene.rootNode.addChildNode(sphere)
        nodes.append(sphere)
    }
    
    // For intermediary locations - CLLocation - add sphere
    
    private func addSphere(for location: CLLocation) {
        let locationTransform = MatrixHelper.transformMatrix(for: matrix_identity_float4x4, originLocation: startingLocation, location: location)
        let stepAnchor = ARAnchor(transform: locationTransform)
        let sphere = BaseNode(title: "Title", location: location)
        sphere.addSphere(with: 0.25, and: .systemMint)
        anchors.append(stepAnchor)
        sphere.location = location
        sceneView.session.add(anchor: stepAnchor)
        sceneView.scene.rootNode.addChildNode(sphere)
        sphere.anchor = stepAnchor
        nodes.append(sphere)
    }
}

extension ViewController: ARSCNViewDelegate {
    
    // MARK: - ARSCNViewDelegate
    
    func session(_ session: ARSession, didFailWithError error: Error) {
        presentMessage(title: "Error", message: error.localizedDescription)
    }
    
    func sessionWasInterrupted(_ session: ARSession) {
        presentMessage(title: "Error", message: "Session Interuption")
    }
    
    func session(_ session: ARSession, cameraDidChangeTrackingState camera: ARCamera) {
        switch camera.trackingState {
        case .normal:
            print("ready")
        case .notAvailable:
            print("wait")
        case .limited(let reason):
            print("limited tracking state: \(reason)")
        }
    }
}

extension ViewController: LocationServiceDelegate {
    
    func trackingLocation(for currentLocation: CLLocation) {
        if currentLocation.horizontalAccuracy <= 65.0 {
            updatedLocations.append(currentLocation)
            
            // If this is our first accurate location and we have setup data 
            // but haven't shown AR annotations yet, show them
            if updatedLocations.count == 1 && done && hasTriedToDisplayAR && !hasDisplayedARAnnotations {
                startingLocation = currentLocation
                DispatchQueue.main.async {
                    self.showARAnnotations()
                }
            }
            
            updateNodePosition()
        }
    }
    
    func trackingLocationDidFail(with error: Error) {
        presentMessage(title: "Error", message: error.localizedDescription)
    }
}

extension ViewController: MKMapViewDelegate {
    
    func mapView(_ mapView: MKMapView, viewFor annotation: MKAnnotation) -> MKAnnotationView? {
        let annotationView = mapView.dequeueReusableAnnotationView(withIdentifier: "annotationView") ?? MKAnnotationView()
        annotationView.rightCalloutAccessoryView = UIButton(type: .detailDisclosure)
        annotationView.canShowCallout = true
        return annotationView
        
    }
    
    func mapView(_ mapView: MKMapView, rendererFor overlay: MKOverlay) -> MKOverlayRenderer {
        if overlay is MKCircle {
            let renderer = MKCircleRenderer(overlay: overlay)
            renderer.fillColor = UIColor.black.withAlphaComponent(0.1)
            renderer.strokeColor = annotationColor
            renderer.lineWidth = 2
            return renderer
        }
        return MKOverlayRenderer()
    }
    
    func mapView(_ mapView: MKMapView, annotationView view: MKAnnotationView, calloutAccessoryControlTapped control: UIControl) {
        let alertController = UIAlertController(title: "Welcome to \(String(describing: title))", message: "You've selected \(String(describing: title))", preferredStyle: .alert)
        let cancelAction = UIAlertAction(title: "OK", style: .cancel, handler: nil)
        alertController.addAction(cancelAction)
        present(alertController, animated: true, completion: nil)
    }
    
    // Add support for user location updates
    func mapView(_ mapView: MKMapView, didUpdate userLocation: MKUserLocation) {
        // Update the map with user location information
        if startingLocation == nil, let location = userLocation.location {
            startingLocation = location
            
            // Only center map if we haven't already loaded annotations
            if mapView.annotations.count == 0 && !done {
                centerMapInInitialCoordinates()
            }
        }
    }
    
    // Track changes to user tracking mode
    func mapView(_ mapView: MKMapView, didChange mode: MKUserTrackingMode, animated: Bool) {
        print("Map tracking mode changed to: \(mode.rawValue)")
    }
}

extension ViewController:  Mapable {
    
    private func addAnchors(steps: [MKRoute.Step]) {
        guard startingLocation != nil else {
            print("ERROR: Cannot add anchors - starting location is nil")
            return
        }
        
        guard steps.count > 0 else {
            print("ERROR: Cannot add anchors - no steps available")
            return
        }
        
        print("Adding AR anchors for \(steps.count) steps and \(locations.count) locations")
        for step in steps { 
            addSphere(for: step) 
            print("Added sphere for step: \(step.instructions)")
        }
        
        for location in locations { 
            addSphere(for: location)
        }
        
        print("Successfully added \(nodes.count) AR nodes")
    }
    
    // Reset map tracking to follow user's heading
    func resetMapTracking() {
        // First set to follow mode
        mapView.setUserTrackingMode(.follow, animated: false)
        
        // Then after a brief delay, switch to follow with heading
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [weak self] in
            self?.mapView.setUserTrackingMode(.followWithHeading, animated: true)
        }
    }
}

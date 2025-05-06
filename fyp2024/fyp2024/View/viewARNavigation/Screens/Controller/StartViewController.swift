//
//  StartViewController.swift
//  fyp2024
//
//  Created by Delta Lamda on 5/5/2025.
//

import UIKit
import MapKit
import CoreLocation
import ARKit

final class StartViewController: UIViewController, Controller, UIGestureRecognizerDelegate {
    @IBOutlet weak var mapView: MKMapView! {
        didSet {
            mapView.showsUserLocation = true
            // Start with follow mode first, we'll switch to heading mode when location data is stable
            mapView.userTrackingMode = .follow
        }
    }
    private var annotationColor = UIColor.blue
    internal var annotations: [POIAnnotation] = []
    private var currentTripLegs: [[CLLocationCoordinate2D]] = []
    weak var delegate: StartViewControllerDelegate?
    var locationService: LocationService = LocationService()
    var navigationService: NavigationService = NavigationService()
    var type: ControllerType = .nav
    private var locations: [CLLocation] = []
    var startingLocation: CLLocation!
    var press: UITapGestureRecognizer!
    private var steps: [MKRoute.Step] = []
    private var userInteractedWithMap: Bool = false
    
    // Add loading indicator and state tracking
    private var isGeneratingRoute: Bool = false
    private lazy var loadingIndicator: UIActivityIndicatorView = {
        let indicator = UIActivityIndicatorView(style: .large)
        indicator.color = .darkGray
        indicator.hidesWhenStopped = true
        indicator.translatesAutoresizingMaskIntoConstraints = false
        return indicator
    }()
    
    // Add loading message label
    private lazy var loadingLabel: UILabel = {
        let label = UILabel()
        label.text = "Generating route..."
        label.textAlignment = .center
        label.textColor = .darkGray
        label.backgroundColor = UIColor.white.withAlphaComponent(0.7)
        label.layer.cornerRadius = 10
        label.layer.masksToBounds = true
        label.isHidden = true
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    // Track if heading is stable
    private var isHeadingStable = false
    
    var destinationLocation: CLLocationCoordinate2D! {
        didSet {
            setupNavigation()
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        if ARConfiguration.isSupported {
            locationService.delegate = self
            guard let locationManager = locationService.locationManager else { return }
            
            // Ensure location permission is requested
            locationManager.requestWhenInUseAuthorization()
            
            // Ensure location updates are started
            locationManager.startUpdatingHeading()
            locationManager.startUpdatingLocation()
            locationService.startUpdatingLocation(locationManager: locationManager)
            
            press = UITapGestureRecognizer(target: self, action: #selector(handleMapTap(gesture:)))
            press.numberOfTapsRequired = 1
            press.delegate = self
            mapView.addGestureRecognizer(press)
            mapView.isUserInteractionEnabled = true
            mapView.delegate = self
            
            // Explicitly set the map to show user location
            mapView.showsUserLocation = true
            mapView.userTrackingMode = .follow
            
            let panGesture = UIPanGestureRecognizer(target: self, action: #selector(handleMapPanGesture(_:)))
            panGesture.delegate = self
            mapView.addGestureRecognizer(panGesture)
            
            // Set up the loading UI
            setupLoadingUI()
            
            // Add back button programmatically
            addBackButton()
            
            print("StartViewController loaded, delegate: \(String(describing: delegate))")
        } else {
            presentMessage(title: "Not Compatible", message: "ARKit is not compatible with this phone.")
            return
        }
    }
    
//    override func viewWillAppear(_ animated: Bool) {
//        super.viewWillAppear(animated)
//        print("StartViewController will appear, delegate exists: \(delegate != nil)")
//    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
        // Give location services a moment to stabilize before enabling heading tracking
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) { [weak self] in
            guard let self = self else { return }
            if !self.userInteractedWithMap {
                self.mapView.setUserTrackingMode(.followWithHeading, animated: true)
            }
        }
    }
    
    private func setupLoadingUI() {
        view.addSubview(loadingIndicator)
        view.addSubview(loadingLabel)
        
        NSLayoutConstraint.activate([
            loadingIndicator.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            loadingIndicator.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            
            loadingLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            loadingLabel.topAnchor.constraint(equalTo: loadingIndicator.bottomAnchor, constant: 10),
            loadingLabel.widthAnchor.constraint(equalToConstant: 200),
            loadingLabel.heightAnchor.constraint(equalToConstant: 40)
        ])
    }
    
    private func showLoadingUI() {
        isGeneratingRoute = true
        loadingIndicator.startAnimating()
        loadingLabel.isHidden = false
        press.isEnabled = false  // Disable taps while generating route
    }
    
    private func hideLoadingUI() {
        DispatchQueue.main.async {
            self.isGeneratingRoute = false
            self.loadingIndicator.stopAnimating()
            self.loadingLabel.isHidden = true
            self.press.isEnabled = true  // Re-enable taps
        }
    }
    
    @objc func handleMapPanGesture(_ gesture: UIPanGestureRecognizer) {
        if gesture.state == .began {
            userInteractedWithMap = true
        }
    }
    
    @objc func handleMapTap(gesture: UIGestureRecognizer) {
        print("Tap detected! State: \(gesture.state.rawValue)")
        
        // Ignore taps if already generating a route
        guard !isGeneratingRoute else {
            print("Ignoring tap - route already being generated")
            return
        }
        
        if gesture.state != UIGestureRecognizer.State.ended {
            return
        }
        
        let touchPoint = gesture.location(in: mapView)
        let coord: CLLocationCoordinate2D = mapView.convert(touchPoint, toCoordinateFrom: mapView)
        print("Tap coordinates: \(coord.latitude), \(coord.longitude)")
        
        // Show loading UI before setting destination to prevent race condition
        showLoadingUI()
        destinationLocation = coord
        userInteractedWithMap = true
    }
    
    private func setupNavigation() {
        // Clean up previous data
        self.annotations.removeAll()
        self.locations.removeAll()
        self.currentTripLegs.removeAll()
        self.steps.removeAll()
        
        let group = DispatchGroup()
        group.enter()
        
        // Add a timeout in case the directions API is too slow or fails
        let timeoutTimer = DispatchSource.makeTimerSource()
        timeoutTimer.schedule(deadline: .now() + 15.0) // 15 seconds timeout
        timeoutTimer.setEventHandler { [weak self] in
            guard let self = self else { return }
            print("Route calculation timed out")
            
            if self.isGeneratingRoute {
                group.leave() // Ensure the group is left in case of timeout
                DispatchQueue.main.async {
                    self.hideLoadingUI()
                    self.presentMessage(title: "Route Timeout", message: "Route calculation is taking too long. Please try again.")
                }
            }
        }
        timeoutTimer.resume()
        
        DispatchQueue.global(qos: .default).async { [weak self] in
            guard let self = self else { return }
            
            if self.destinationLocation != nil {
                print("Requesting directions to: \(self.destinationLocation!)")
                
                let request = MKDirections.Request()
                self.navigationService.getDirections(destinationLocation: self.destinationLocation, request: request) { [weak self] steps in
                    guard let self = self else { return }
                    
                    print("Received \(steps.count) steps in directions response")
                    
                    // Cancel timeout timer as we got a response
                    timeoutTimer.cancel()
                    
                    if steps.isEmpty {
                        print("Warning: No steps returned from navigation service")
                        DispatchQueue.main.async {
                            self.hideLoadingUI()
                            self.presentMessage(title: "Route Error", message: "Could not generate a route to this location.")
                        }
                        group.leave()
                        return
                    }
                    
                    // Add steps to our collection and continue
                    for step in steps {
                        self.annotations.append(POIAnnotation(coordinate: step.getLocation().coordinate, name: "N " + step.instructions))
                    }
                    self.steps.append(contentsOf: steps)
                    group.leave()
                }
            } else {
                // If destination is nil, exit
                print("Error: Destination is nil")
                timeoutTimer.cancel()
                group.leave()
                self.hideLoadingUI()
            }
            
            group.wait()
            print("Group wait completed with \(self.steps.count) steps")
            
            // Check if we got valid steps, otherwise hide loading and return
            if self.steps.isEmpty {
                DispatchQueue.main.async {
                    self.hideLoadingUI()
                    if self.destinationLocation != nil {
                        self.presentMessage(title: "Route Error", message: "Could not generate a route to this location.")
                    }
                }
                return
            }
            
            print("Beginning to process route data")
            self.getLocationData()
        }
    }
    
    private func getLocationData() {
        for (index, step) in steps.enumerated() {
            setTripLegFromStep(step, and: index)
        }
        
        for leg in currentTripLegs {
            update(intermediary: leg)
        }
        
        // Draw route on map
//        addRoutToMap()
        
        centerMapInInitialCoordinates()
        showPointsOfInterestInMap(currentTripLegs: currentTripLegs)
        addMapAnnotations()
        
        // Hide loading before showing the alert
        DispatchQueue.main.async {
            self.hideLoadingUI()
            
            // Show the route on the map before asking for confirmation
            self.zoomToShowEntireRoute()
            
            let alertController = UIAlertController(title: "Navigate to your destination?", message: "You've selected destination.", preferredStyle: .alert)
            
            let cancelAction = UIAlertAction(title: "No thanks.", style: .cancel, handler: { action in
                DispatchQueue.main.async {
                    self.destinationLocation = nil
                    self.annotations.removeAll()
                    self.locations.removeAll()
                    self.currentTripLegs.removeAll()
                    self.steps.removeAll()
                    self.mapView.removeAnnotations(self.mapView.annotations)
                    self.mapView.removeOverlays(self.mapView.overlays)
                }
            })
            
            let okayAction = UIAlertAction(title: "Go!", style: .default, handler: { action in
                let destination = CLLocation(latitude: self.destinationLocation.latitude, longitude: self.destinationLocation.longitude)
                self.delegate?.startNavigation(with: self.annotations, for: destination, and: self.currentTripLegs, and: self.steps)
            })
            
            alertController.addAction(cancelAction)
            alertController.addAction(okayAction)
            self.present(alertController, animated: true, completion: nil)
        }
    }
    
    private func addRouteToMap() {
        // Add polylines for each leg of the trip
        for leg in currentTripLegs {
            if leg.count > 1 {
                let polyline = MKPolyline(coordinates: leg, count: leg.count)
                DispatchQueue.main.async {
                    self.mapView.addOverlay(polyline)
                }
            }
        }
        
        // Also add direct route line from each step for clarity
        if steps.count > 1 {
            var routePoints = steps.map { $0.polyline.coordinate }
            let polyline = MKPolyline(coordinates: &routePoints, count: routePoints.count)
            DispatchQueue.main.async {
                self.mapView.addOverlay(polyline)
            }
        }
    }
    
    private func zoomToShowEntireRoute() {
        if steps.isEmpty { return }
        
        var points: [CLLocationCoordinate2D] = []
        
        // Add starting location
        if let start = startingLocation {
            points.append(start.coordinate)
        }
        
        // Add all step coordinates
        points.append(contentsOf: steps.map { $0.polyline.coordinate })
        
        // Calculate the map rect that contains all points
        let mapRect = points.reduce(MKMapRect.null) { result, coordinate in
            let point = MKMapPoint(coordinate)
            let rect = MKMapRect(x: point.x, y: point.y, width: 0, height: 0)
            return result.union(rect)
        }
        
        // Add padding
        let padding: CGFloat = 100.0
        mapView.setVisibleMapRect(mapRect, edgePadding: UIEdgeInsets(top: padding, left: padding, bottom: padding, right: padding), animated: true)
    }
    
    private func setLeg(from previous: CLLocation, to next: CLLocation) -> [CLLocationCoordinate2D] {
        return CLLocationCoordinate2D.getIntermediaryLocations(currentLocation: previous, destinationLocation: next)
    }
    
    private func showPointsOfInterestInMap(currentTripLegs: [[CLLocationCoordinate2D]]) {
        mapView.removeAnnotations(mapView.annotations)
        for tripLeg in currentTripLegs {
            for coordinate in tripLeg {
                let poi = POIAnnotation(coordinate: coordinate, name: String(describing: coordinate))
                mapView.addAnnotation(poi)
            }
        }
    }
    
    private func update(intermediary locations: [CLLocationCoordinate2D]) {
        for intermediaryLocation in locations {
            annotations.append(POIAnnotation(coordinate: intermediaryLocation, name: String(describing:intermediaryLocation)))
            self.locations.append(CLLocation(latitude: intermediaryLocation.latitude, longitude: intermediaryLocation.longitude))
        }
    }
    
    private func setTripLegFromStep(_ tripStep: MKRoute.Step, and index: Int) {
        if index > 0 {
            getTripLeg(for: index, and: tripStep)
        } else {
            getInitialLeg(for: tripStep)
        }
    }
    
    private func getTripLeg(for index: Int, and tripStep: MKRoute.Step) {
        let previousIndex = index - 1
        let previousStep = steps[previousIndex]
        let previousLocation = CLLocation(latitude: previousStep.polyline.coordinate.latitude, longitude: previousStep.polyline.coordinate.longitude)
        let nextLocation = CLLocation(latitude: tripStep.polyline.coordinate.latitude, longitude: tripStep.polyline.coordinate.longitude)
        let intermediarySteps = CLLocationCoordinate2D.getIntermediaryLocations(currentLocation: previousLocation, destinationLocation: nextLocation)
        currentTripLegs.append(intermediarySteps)
    }
    
    private func getInitialLeg(for tripStep: MKRoute.Step) {
        let nextLocation = CLLocation(latitude: tripStep.polyline.coordinate.latitude, longitude: tripStep.polyline.coordinate.longitude)
        let intermediaries = CLLocationCoordinate2D.getIntermediaryLocations(currentLocation: startingLocation, destinationLocation: nextLocation)
        currentTripLegs.append(intermediaries)
    }
    
    private func addMapAnnotations() {
        annotations.forEach { annotation in
            DispatchQueue.main.async {
                if let title = annotation.title, title.hasPrefix("N") {
                    self.annotationColor = .green
                } else {
                    self.annotationColor = .blue
                }
                self.mapView?.addAnnotation(annotation)
                self.mapView.addOverlay(MKCircle(center: annotation.coordinate, radius: 0.2))
            }
        }
    }
    
    private func addBackButton() {
        let backButton = UIButton(type: .system)
        backButton.setTitle("Back", for: .normal)
        
        // Check if we can use SF Symbols (iOS 13+)
        if #available(iOS 13.0, *) {
            backButton.setImage(UIImage(systemName: "arrowshape.turn.up.backward.fill"), for: .normal)
        }
        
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
            backButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 12),
            backButton.widthAnchor.constraint(equalToConstant: 88),
            backButton.heightAnchor.constraint(equalToConstant: 30)
        ])
        
        print("Back button added programmatically to StartViewController")
    }
    
    @objc func backButtonTapped() {
        print("Back button tapped in StartViewController")
        self.dismiss(animated: true, completion: nil)
    }
    
}

extension StartViewController: LocationServiceDelegate, MessagePresenting, Mapable {
    func trackingLocation(for currentLocation: CLLocation) {
        startingLocation = currentLocation
        
        // Show user location quickly on first fix
        if !userInteractedWithMap && !mapView.showsUserLocation {
            mapView.showsUserLocation = true
            
            // Center on user but don't enable heading tracking right away
            let region = MKCoordinateRegion(center: currentLocation.coordinate,
                                            latitudinalMeters: 500,
                                            longitudinalMeters: 500)
            mapView.setRegion(region, animated: true)
        }
//        // Print location status
//        print("Location update received: \(currentLocation.coordinate), accuracy: \(currentLocation.horizontalAccuracy)")
    }
    
    func trackingLocationDidFail(with error: Error) {
        presentMessage(title: "Error", message: error.localizedDescription)
    }
    
    func resetMapPosition() {
        userInteractedWithMap = false
        centerMapInInitialCoordinates()
        
        // Use two-stage tracking reset to avoid rotation issues
        mapView.setUserTrackingMode(.follow, animated: false)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [weak self] in
            self?.mapView.setUserTrackingMode(.followWithHeading, animated: true)
        }
    }
}

extension StartViewController: MKMapViewDelegate {
    func mapView(_ mapView: MKMapView, viewFor annotation: MKAnnotation) -> MKAnnotationView? {
        let annotationView = mapView.dequeueReusableAnnotationView(withIdentifier: "annotationView") ?? MKAnnotationView()
        annotationView.rightCalloutAccessoryView = UIButton(type: .detailDisclosure)
        annotationView.canShowCallout = true
        return annotationView
    }
    
    func mapView(_ mapView: MKMapView, rendererFor overlay: MKOverlay) -> MKOverlayRenderer {
        if overlay is MKPolyline {
            // For route lines
            let renderer = MKPolylineRenderer(overlay: overlay)
            renderer.strokeColor = UIColor.blue
            renderer.lineWidth = 5.0
            return renderer
        }
        
        if overlay is MKCircle {
            let renderer = MKCircleRenderer(overlay: overlay)
            renderer.fillColor = UIColor.black.withAlphaComponent(0.1)
            renderer.strokeColor = annotationColor
            renderer.lineWidth = 2
            return renderer
        }
        
        return MKOverlayRenderer()
    }
    
    func mapView(_ mapView: MKMapView, didUpdate userLocation: MKUserLocation) {
        // If this is the first update and user hasn't interacted, center the map
        if startingLocation == nil && !userInteractedWithMap {
            startingLocation = userLocation.location
            centerMapInInitialCoordinates()
        }
    }
    
    func mapView(_ mapView: MKMapView, didChange mode: MKUserTrackingMode, animated: Bool) {
        // Handle tracking mode changes
        if mode == .none {
            userInteractedWithMap = true
        }
    }
}

extension StartViewController {
    func gestureRecognizer(_ gestureRecognizer: UIGestureRecognizer, shouldRecognizeSimultaneouslyWith otherGestureRecognizer: UIGestureRecognizer) -> Bool {
        return true
    }
}

extension NavigationService {
    func getDirectionsWithErrorHandling(destinationLocation: CLLocationCoordinate2D, request: MKDirections.Request, completion: @escaping ([MKRoute.Step], Error?) -> Void) {
        var steps: [MKRoute.Step] = []
        
        let placeMark = MKPlacemark(coordinate: destinationLocation)
        
        request.destination = MKMapItem(placemark: placeMark)
        request.source = MKMapItem.forCurrentLocation()
        request.requestsAlternateRoutes = false
        request.transportType = .walking
        
        let directions = MKDirections(request: request)
        
        directions.calculate { response, error in
            if let error = error {
                print("Error getting directions: \(error.localizedDescription)")
                completion([], error)
                return
            }
            
            guard let response = response else {
                print("Error: No response from directions API")
                completion([], NSError(domain: "NavigationService", code: 0, userInfo: [NSLocalizedDescriptionKey: "No response from directions API"]))
                return
            }
            
            if response.routes.isEmpty {
                print("Error: No routes found")
                completion([], NSError(domain: "NavigationService", code: 1, userInfo: [NSLocalizedDescriptionKey: "No routes found"]))
                return
            }
            
            for route in response.routes {
                steps.append(contentsOf: route.steps)
            }
            
            completion(steps, nil)
        }
    }
}

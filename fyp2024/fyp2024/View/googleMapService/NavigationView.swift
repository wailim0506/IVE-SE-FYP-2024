////
////  mapTesting.swift
////  fyp2024
////
////  Created by Delta Lamda on 24/1/2025.
////
//
//import SwiftUI
//import CoreLocation
//import GoogleMaps
//
//struct NavigationView: View {
//    @StateObject private var locationManager = LocationManager()
//    let destinationLatitude: Double
//    let destinationLongitude: Double
//    
//    @State private var camera: GMSCameraPosition
//    @State private var mapError: String?
//    @State private var estimatedTime: String?
//    @State private var estimatedDistance: String?
//    @State private var routeSteps: [String] = []
//    @State private var isShowingDirections = false
//    @State private var showRouteInfo = false
//    
//    init(destinationLat: Double, destinationLong: Double) {
//        self.destinationLatitude = destinationLat
//        self.destinationLongitude = destinationLong
//        
//        _camera = State(initialValue: GMSCameraPosition(
//            latitude: destinationLat,
//            longitude: destinationLong,
//            zoom: 15.0
//        ))
//    }
//    
//    var body: some View {
//        ZStack(alignment: .top) {
//            if mapError == nil {
//                MapView(camera: $camera,
//                       destinationCoordinate: CLLocationCoordinate2D(
//                        latitude: destinationLatitude,
//                        longitude: destinationLongitude
//                       ),
//                       onRouteReceived: { time, distance, steps in
//                    self.estimatedTime = time
//                    self.estimatedDistance = distance
//                    self.routeSteps = steps
//                    self.showRouteInfo = true
//                },
//                       onError: { error in
//                    mapError = error
//                })
//                .edgesIgnoringSafeArea(.all)
//                
//                // Route Information Overlay
//                VStack(spacing: 0) {
//                    if showRouteInfo {
//                        RouteInfoView(
//                            time: estimatedTime ?? "",
//                            distance: estimatedDistance ?? "",
//                            steps: routeSteps,
//                            isShowingDirections: $isShowingDirections
//                        )
//                    }
//                    
//                    Spacer()
//                    
//                    // Control Buttons
//                    HStack(spacing: 20) {
//                        Button(action: { centerOnUser() }) {
//                            Image(systemName: "location.fill")
//                                .font(.title2)
//                                .foregroundColor(.blue)
//                                .frame(width: 50, height: 50)
//                                .background(Color.white)
//                                .clipShape(Circle())
//                                .shadow(radius: 2)
//                        }
//                        
//                        Button(action: { centerOnDestination() }) {
//                            Image(systemName: "mappin.circle.fill")
//                                .font(.title2)
//                                .foregroundColor(.red)
//                                .frame(width: 50, height: 50)
//                                .background(Color.white)
//                                .clipShape(Circle())
//                                .shadow(radius: 2)
//                        }
//                        
//                        Button(action: {
//                            openInGoogleMaps(destination: CLLocationCoordinate2D(
//                                latitude: destinationLatitude,
//                                longitude: destinationLongitude
//                            ))
//                        }) {
//                            Image(systemName: "arrow.triangle.turn.up.right.diamond.fill")
//                                .font(.title2)
//                                .foregroundColor(.blue)
//                                .frame(width: 50, height: 50)
//                                .background(Color.white)
//                                .clipShape(Circle())
//                                .shadow(radius: 2)
//                        }
//                    }
//                    .padding(.bottom, 30)
//                }
//            } else {
//                Text("Map Error")
//                    .font(.headline)
//                    .foregroundColor(.red)
//                Text(mapError ?? "Unknown error")
//                    .font(.body)
//                    .foregroundColor(.gray)
//                    .padding()
//            }
//        }
//    }
//    
//    private func openInGoogleMaps(destination: CLLocationCoordinate2D) {
//        if let userLocation = locationManager.location?.coordinate {
//            let urlString = "comgooglemaps://?saddr=\(userLocation.latitude),\(userLocation.longitude)&daddr=\(destination.latitude),\(destination.longitude)&directionsmode=driving"
//            
//            if let url = URL(string: urlString), UIApplication.shared.canOpenURL(url) {
//                UIApplication.shared.open(url, options: [:], completionHandler: nil)
//            } else {
//                let webUrlString = "https://www.google.com/maps/dir/?api=1&origin=\(userLocation.latitude),\(userLocation.longitude)&destination=\(destination.latitude),\(destination.longitude)&travelmode=driving"
//                if let webUrl = URL(string: webUrlString) {
//                    UIApplication.shared.open(webUrl, options: [:], completionHandler: nil)
//                }
//            }
//        }
//    }
//    
//    private func centerOnUser() {
//        if let location = locationManager.location {
//            withAnimation {
//                camera = GMSCameraPosition(
//                    latitude: location.coordinate.latitude,
//                    longitude: location.coordinate.longitude,
//                    zoom: 15.0
//                )
//            }
//        }
//    }
//    
//    private func centerOnDestination() {
//        withAnimation {
//            camera = GMSCameraPosition(
//                latitude: destinationLatitude,
//                longitude: destinationLongitude,
//                zoom: 15.0
//            )
//        }
//    }
//}
//
//struct RouteInfoView: View {
//    let time: String
//    let distance: String
//    let steps: [String]
//    @Binding var isShowingDirections: Bool
//    
//    var body: some View {
//        VStack(spacing: 12) {
//            // Time and Distance
//            HStack(spacing: 20) {
//                HStack {
//                    Image(systemName: "clock.fill")
//                        .foregroundColor(.blue)
//                    Text(time)
//                        .foregroundColor(.blue)
//                        .fontWeight(.medium)
//                }
//                
//                Divider()
//                    .frame(height: 20)
//                
//                HStack {
//                    Image(systemName: "arrow.left.and.right")
//                        .foregroundColor(.blue)
//                    Text(distance)
//                        .foregroundColor(.blue)
//                        .fontWeight(.medium)
//                }
//            }
//            .padding(.vertical, 12)
//            .padding(.horizontal, 16)
//            .background(Color.white)
//            .cornerRadius(12)
//            .shadow(radius: 2)
//            
//            if !steps.isEmpty {
//                // Directions Toggle Button
//                Button(action: {
//                    withAnimation(.spring()) {
//                        isShowingDirections.toggle()
//                    }
//                }) {
//                    HStack {
//                        Text(isShowingDirections ? "Hide Directions" : "Show Directions")
//                            .foregroundStyle(.blue)
//                            .fontWeight(.medium)
//                        Image(systemName: isShowingDirections ? "chevron.up" : "chevron.down")
//                    }
//                    .foregroundColor(.blue)
//                    .padding(.vertical, 8)
//                    .padding(.horizontal, 16)
//                    .background(Color.white)
//                    .cornerRadius(12)
//                    .shadow(radius: 2)
//                }
//                
//                // Directions List
//                if isShowingDirections {
//                    ScrollView {
//                        VStack(alignment: .leading, spacing: 12) {
//                            ForEach(steps.indices, id: \.self) { index in
//                                HStack(alignment: .top, spacing: 12) {
//                                    Text("\(index + 1).")
//                                        .font(.subheadline)
//                                        .foregroundColor(.gray)
//                                        .frame(width: 25, alignment: .leading)
//                                    
//                                    Text(steps[index])
//                                        .foregroundStyle(.blue)
//
//                                        .font(.subheadline)
//                                }
//                                .padding(.horizontal)
//                                
//                                if index < steps.count - 1 {
//                                    Divider()
//                                        .padding(.leading, 37)
//                                }
//                            }
//                        }
//                        .padding(.vertical)
//                    }
//                    .frame(maxHeight: 300)
//                    .background(Color.white)
//                    .cornerRadius(12)
//                    .shadow(radius: 2)
//                    .transition(.move(edge: .top))
//                }
//            }
//        }
//        .padding()
//    }
//}
//
//struct MapView: UIViewRepresentable {
//    @Binding var camera: GMSCameraPosition
//    let destinationCoordinate: CLLocationCoordinate2D
//    var onRouteReceived: (String, String, [String]) -> Void
//    var onError: (String) -> Void
//    
//    private let mapView: GMSMapView
//    
//    init(camera: Binding<GMSCameraPosition>,
//         destinationCoordinate: CLLocationCoordinate2D,
//         onRouteReceived: @escaping (String, String, [String]) -> Void,
//         onError: @escaping (String) -> Void) {
//        self._camera = camera
//        self.destinationCoordinate = destinationCoordinate
//        self.onRouteReceived = onRouteReceived
//        self.onError = onError
//        
//        let mapView = GMSMapView.map(withFrame: .zero, camera: camera.wrappedValue)
//        mapView.isMyLocationEnabled = true
//        mapView.settings.myLocationButton = false
//        mapView.settings.compassButton = true
//        mapView.settings.rotateGestures = true
//        mapView.settings.tiltGestures = true
//        mapView.settings.scrollGestures = true
//        mapView.settings.zoomGestures = true
//        self.mapView = mapView
//    }
//    
//    func makeUIView(context: Context) -> GMSMapView {
//        mapView.delegate = context.coordinator
//        
//        if let userLocation = mapView.myLocation?.coordinate {
//            fetchAndDisplayRoute(from: userLocation)
//        }
//        
//        return mapView
//    }
//    
//    func updateUIView(_ mapView: GMSMapView, context: Context) {
//        if mapView.camera != camera {
//            mapView.animate(to: camera)
//        }
//    }
//    
//    private func fetchAndDisplayRoute(from origin: CLLocationCoordinate2D) {
//        let session = URLSession.shared
//        let apiKey = "AIzaSyDcAvzEYUcByG9DFSflyE6jsbmplelEZ_Y"
//        let urlString = "https://maps.googleapis.com/maps/api/directions/json?origin=\(origin.latitude),\(origin.longitude)&destination=\(destinationCoordinate.latitude),\(destinationCoordinate.longitude)&key=\(apiKey)"
//        
//        guard let url = URL(string: urlString) else { return }
//        
//        let task = session.dataTask(with: url) { (data, response, error) in
//            if let error = error {
//                print("Error fetching route: \(error)")
//                return
//            }
//            
//            guard let data = data else { return }
//            
//            do {
//                if let json = try JSONSerialization.jsonObject(with: data, options: []) as? [String: Any],
//                   let routes = json["routes"] as? [[String: Any]],
//                   let route = routes.first,
//                   let legs = route["legs"] as? [[String: Any]],
//                   let leg = legs.first {
//                    
//                    var timeText: String?
//                    var distanceText: String?
//                    if let duration = leg["duration"] as? [String: Any],
//                       let distance = leg["distance"] as? [String: Any] {
//                        timeText = duration["text"] as? String
//                        distanceText = distance["text"] as? String
//                    }
//                    
//                    var directions: [String] = []
//                    if let steps = leg["steps"] as? [[String: Any]] {
//                        directions = steps.compactMap { step -> String? in
//                            guard let instruction = step["html_instructions"] as? String else { return nil }
//                            return instruction.replacingOccurrences(of: "<[^>]+>", with: "", options: .regularExpression)
//                        }
//                    }
//                    
//                    if let overviewPolyline = route["overview_polyline"] as? [String: Any],
//                       let points = overviewPolyline["points"] as? String {
//                        DispatchQueue.main.async {
//                            self.mapView.clear()
//                            
//                            let marker = GMSMarker(position: destinationCoordinate)
//                            marker.map = self.mapView
//                            
//                            if let path = GMSPath(fromEncodedPath: points) {
//                                let polyline = GMSPolyline(path: path)
//                                polyline.strokeWidth = 3
//                                polyline.strokeColor = .blue
//                                polyline.map = self.mapView
//                                
//                                let bounds = GMSCoordinateBounds(path: path)
//                                let update = GMSCameraUpdate.fit(bounds, withPadding: 50.0)
//                                self.mapView.animate(with: update)
//                                
//                                if let time = timeText, let distance = distanceText {
//                                    self.onRouteReceived(time, distance, directions)
//                                }
//                            }
//                        }
//                    }
//                }
//            } catch {
//                print("Error parsing route data: \(error)")
//            }
//        }
//        task.resume()
//    }
//    
//    func makeCoordinator() -> Coordinator {
//        Coordinator(self)
//    }
//    
//    class Coordinator: NSObject, GMSMapViewDelegate {
//        var parent: MapView
//        private var lastLocationUpdate: Date = Date()
//        private let updateInterval: TimeInterval = 5 // Update route every 5 seconds
//        
//        init(_ parent: MapView) {
//            self.parent = parent
//        }
//        
//        func mapView(_ mapView: GMSMapView, didChange position: GMSCameraPosition) {
//            DispatchQueue.main.async {
//                self.parent.camera = position
//            }
//        }
//        
//        func mapView(_ mapView: GMSMapView, didTapAt coordinate: CLLocationCoordinate2D) {
//            // Handle map taps if needed
//        }
//        
//        // Check for location updates
//        func mapView(_ mapView: GMSMapView, idleAt position: GMSCameraPosition) {
//            let now = Date()
//            if now.timeIntervalSince(lastLocationUpdate) >= updateInterval,
//               let userLocation = mapView.myLocation?.coordinate {
//                parent.fetchAndDisplayRoute(from: userLocation)
//                lastLocationUpdate = now
//            }
//        }
//    }
//}
//
//class LocationManager: NSObject, ObservableObject, CLLocationManagerDelegate {
//    private let locationManager = CLLocationManager()
//    @Published var location: CLLocation?
//    
//    override init() {
//        super.init()
//        locationManager.delegate = self
//        locationManager.desiredAccuracy = kCLLocationAccuracyBest
//        locationManager.requestWhenInUseAuthorization()
//        locationManager.startUpdatingLocation()
//    }
//    
//    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
//        guard let location = locations.last else { return }
//        self.location = location
//    }
//    
//    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
//        print("Location manager failed with error: \(error.localizedDescription)")
//    }
//}
//
//struct NavigationView_Previews: PreviewProvider {
//    static var previews: some View {
//        NavigationView(destinationLat: 22.3193, destinationLong: 114.1694)
//    }
//}

//
//  controllerLocation.swift
//  fyp2024
//
//  Created by HwH on 3/14/25.
//

import Foundation
import CoreLocation

class controllerLocation: NSObject, ObservableObject, CLLocationManagerDelegate {
    private let manager = CLLocationManager()
    @Published var location: CLLocation?
    private var latitude: Double = 0
    private var longitude: Double = 0
    private var newestJSON: Any?
    private var locationUpdateTimer: Timer?

    override init() {
        super.init()
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyBest
        manager.distanceFilter = kCLDistanceFilterNone
        setupLocationMonitoring()
    }

    // Configure continuous location monitoring
    func setupLocationMonitoring() {
            let status = manager.authorizationStatus
            switch status {
            case .notDetermined:
                manager.requestWhenInUseAuthorization()
            case .authorizedWhenInUse, .authorizedAlways:
                startLocationUpdates()
            case .denied, .restricted:
                print("Location access denied or restricted")
            @unknown default:
                break
            }
        }
    
    private func startLocationUpdates() {
            manager.startUpdatingLocation()
            
            // Invalidate any existing timer
            locationUpdateTimer?.invalidate()
            
            // Create a timer to process location updates every 10 seconds
            locationUpdateTimer = Timer.scheduledTimer(withTimeInterval: 10.0, repeats: true) { [weak self] _ in
                guard let self = self, let currentLocation = self.location else { return }
                self.latitude = currentLocation.coordinate.latitude
                self.longitude = currentLocation.coordinate.longitude
            }
        }
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let newLocation = locations.last else { return }
        location = newLocation
        latitude = newLocation.coordinate.latitude
        longitude = newLocation.coordinate.longitude
    }

    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        print("Failed to get location: \(error.localizedDescription)")
    }
    
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        switch manager.authorizationStatus {
        case .authorizedWhenInUse, .authorizedAlways:
            manager.startUpdatingLocation()
        case .denied, .restricted:
            print("Location access denied or restricted")
            latitude = 0
            longitude = 0
        case .notDetermined:
            break
        @unknown default:
            break
        }
    }
    
    //Return current coordinates
    func getCoordinates() -> (latitude: Double, longitude: Double) {
        if latitude != 0 && longitude != 0 {
            return (latitude, longitude)
        } else {
            print("Time out")
            return (0, 0)
        }
    }
    
    // Function to store the JSON string into local folder
    func storeLocal(JSONStr: String, fileNumber: Int) {
        let fileManager = FileManager.default
        if let documentsDirectory = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first {
            let filename: String
            
            switch fileNumber {
            case 1:
                filename = "hotSpot.json"
            case 2:
                filename = "modelAnchor.json"
            default:
                filename = "defaultData.json"
                print("Error storeLoacal")
            }
            
            let fileURL = documentsDirectory.appendingPathComponent(filename)
            let content = JSONStr
            
            do {
                try content.write(to: fileURL, atomically: true, encoding: .utf8)
                print("File written successfully to: \(fileURL)")
            } catch {
                print("Error writing file: \(error)")
            }
        }
    }
    
    //Get data from DB HotSpot
    func getHotSpot(){
        guard let url = URL(string: "http://\(ApiConfig.shared.baseURL):8000/api/hotSpot.php") else { return }
        
        let task = URLSession.shared.dataTask(with: url) { (data, response, error) in
            if let error = error {
                print("Error: \(error)")
                return
            }
            
            guard let data = data else {
                print("No data returned")
                return
            }
            
            do {
                //Get JSON
                let jsonObject = try JSONSerialization.jsonObject(with: data, options: [])
                print("Data received!")
                
                //Write into local folder
                let jsonData = try JSONSerialization.data(withJSONObject: jsonObject, options: .prettyPrinted)
                if let jsonStr = String(data: jsonData, encoding: .utf8) {
                    self.storeLocal(JSONStr: jsonStr, fileNumber: 1)
                } else {
                    print("Error converting JSON data to String")
                }

            } catch {
                print("Error parsing JSON: \(error)")
            }
        }
        
        task.resume()
    }
    
    //Get data from DB model anchor
    func getModelAnchor(){
        guard let url = URL(string: "http://\(ApiConfig.shared.baseURL):8000/api/modelAnchor.php") else { return }
        
        let task = URLSession.shared.dataTask(with: url) { (data, response, error) in
            if let error = error {
                print("Error: \(error)")
                return
            }
            
            guard let data = data else {
                print("No data returned")
                return
            }
            
            do {
                //Get JSON
                let jsonObject = try JSONSerialization.jsonObject(with: data, options: [])
                print("Data received!")
                
                //Write into local folder
                let jsonData = try JSONSerialization.data(withJSONObject: jsonObject, options: .prettyPrinted)
                if let jsonStr = String(data: jsonData, encoding: .utf8) {
                    self.storeLocal(JSONStr: jsonStr, fileNumber: 2)
                } else {
                    print("Error converting JSON data to String")
                }

            } catch {
                print("Error parsing JSON: \(error)")
            }
        }
        
        task.resume()
    }
    
    //Check whether the file is exists
    func fileExists() -> Bool{
        let fileManager = FileManager.default
        
        if let documentsDirectory = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first {
            let fileURL = documentsDirectory.appendingPathComponent("hotSpot.json")
            
            // Check if the file already exists
            if fileManager.fileExists(atPath: fileURL.path) {
                return true
            } else {
                return false
            }
        }
        return false
    }
    
    //Read the JSON string mapPin
    func readLocalData() -> [mapPin]? {
        let fileManager = FileManager.default
        let fileName = "hotSpot.json"
        
        if let documentsDirectory = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first {
            let fileURL = documentsDirectory.appendingPathComponent(fileName)
            
            //Read from local when offline
            if fileManager.fileExists(atPath: fileURL.path) {
                do {
                    let data = try Data(contentsOf: fileURL)
                    let decoder = JSONDecoder()
                    //Remove outter JSON
                    let response = try decoder.decode(HotSpotJSON.self, from: data)
                    print("Data read successfully from: \(fileURL)")
                    return response.data
                } catch {
                    print("Error reading file or parsing JSON: \(error)")
                    return nil
                }
            } else {
                print("File not found at path: \(fileURL.path)")
                return nil
            }
        }
        return nil
    }
    
    //Read the JSON string hotSpot
    func readLocalDataHotSpot() -> [HotSpot]? {
        let fileManager = FileManager.default
        let fileName = "hotSpot.json"
        
        if let documentsDirectory = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first {
            let fileURL = documentsDirectory.appendingPathComponent(fileName)
            
            //Read from local when offline
            if fileManager.fileExists(atPath: fileURL.path) {
                do {
                    let data = try Data(contentsOf: fileURL)
                    let decoder = JSONDecoder()
                    //Remove outter JSON
                    let response = try decoder.decode(HSJSON.self, from: data)
                    print("Data read successfully from: \(fileURL)")
                    return response.data
                } catch {
                    print("Error reading file or parsing JSON: \(error)")
                    return nil
                }
            } else {
                print("File not found at path: \(fileURL.path)")
                return nil
            }
        }
        return nil
    }
    
    //Read the JSON string ModelAnchor
    func readLocalDataModelAnchor() -> [modelAnchor]? {
        let fileManager = FileManager.default
        let fileName = "modelAnchor.json"
        
        if let documentsDirectory = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first {
            let fileURL = documentsDirectory.appendingPathComponent(fileName)
            
            //Read from local when offline
            if fileManager.fileExists(atPath: fileURL.path) {
                do {
                    let data = try Data(contentsOf: fileURL)
                    let decoder = JSONDecoder()
                    //Remove outter JSON
                    let response = try decoder.decode(ModelAnchorJSON.self, from: data)
                    print("Data read successfully from: \(fileURL)")
                    return response.data
                } catch {
                    print("Error reading file or parsing JSON: \(error)")
                    return nil
                }
            } else {
                print("File not found at path: \(fileURL.path)")
                return nil
            }
        }
        return nil
    }
    
    //Get both model anchor and hostSpot data
    func loadData() -> (modelAnchors: [modelAnchor], hotSpots: [HotSpot]) {
        let modelAnchors = readLocalDataModelAnchor() ?? []
        let hotSpots = readLocalDataHotSpot() ?? []
        
        return (modelAnchors: modelAnchors, hotSpots: hotSpots)
    }
    
    //Get hotspot latitude, longitude and name by model id
    func getHotSpotCoords(modelID: String) -> (latitude: CLLocationDegrees, longitude: CLLocationDegrees, scopeRadius: CLLocationDegrees, name: String) {
        let (modelAnchors, hotSpots) = loadData()
        
        guard let anchor = modelAnchors.first(where: { $0.ModelID == modelID }),
              let hotSpot = hotSpots.first(where: { $0.id == anchor.HotSpotID }) else {
            return (latitude: 0.0, longitude: 0.0, scopeRadius: 0.0, name: "")
        }
        
        let latitude = Double(hotSpot.latitude) ?? 0.0
        let longitude = Double(hotSpot.longitude) ?? 0.0
        let scopeRadius = Double(hotSpot.scope) ?? 0.0
        let name = hotSpot.name ?? ""
        
        return (latitude: latitude, longitude: longitude, scopeRadius: scopeRadius, name: name)
    }
    
    //Check whether the point in a circle scope
    func isPointInCircularScope(centerLatitude: CLLocationDegrees,
                               centerLongitude: CLLocationDegrees,
                               radiusInMeters: CLLocationDistance) -> Bool {
        
        let coords = getCoordinates()   //Get current loc
        let currentLocation = CLLocation(latitude: coords.latitude, longitude: coords.longitude)
        let centerLocation = CLLocation(latitude: centerLatitude, longitude: centerLongitude)
        
        let distance = currentLocation.distance(from: centerLocation)
        
        return distance <= radiusInMeters
    }
    
}

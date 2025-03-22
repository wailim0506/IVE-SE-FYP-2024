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
    private var latitude:Double = 0
    private var longitude:Double = 0
    private var newestJSON: Any?

    override init() {
        super.init()
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyBest
        manager.distanceFilter = kCLDistanceFilterNone
    }

    //Get current latitude and longitude
    func requestLocation() {
        let status = manager.authorizationStatus
        switch status {
        case .notDetermined:
            manager.requestWhenInUseAuthorization()
        case .authorizedWhenInUse, .authorizedAlways:
            manager.requestLocation()
        case .denied, .restricted:
            print("Location access denied or restricted")
        @unknown default:
            break
        }
    }
    
    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        location = locations.first
        manager.stopUpdatingLocation()
        if let loc = location {
            latitude = loc.coordinate.latitude
            longitude = loc.coordinate.longitude
            print("Loaction got! Latitude: \(latitude), Longitude: \(longitude)")
        }
    }

    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        print("Failed to get location: \(error.localizedDescription)")
    }
    
    //Return current coordinates
    func getCoordinates() -> (latitude: Double, longitude: Double) {
        if(latitude != 0 && longitude != 0){
            return (latitude, longitude)
        }else{
            print("Time out")
            return (0, 0)
        }
    }
    
    // Function to store the JSON string into local folder
    func storeLocal(JSONStr: String) {
        let fileManager = FileManager.default
        if let documentsDirectory = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first {
            let fileURL = documentsDirectory.appendingPathComponent("hotSpot.json")
            let content = JSONStr
            
            do {
                try content.write(to: fileURL, atomically: true, encoding: .utf8)
                print("File written successfully to: \(fileURL)")
            } catch {
                print("Error writing file: \(error)")
            }
        }
    }
    
    //Get data from DB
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
                    self.storeLocal(JSONStr: jsonStr)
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
    
    //Read the JSON string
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

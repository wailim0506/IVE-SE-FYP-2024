//
// Copyright 2024 Google LLC. All Rights Reserved.
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//      http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.
//

import ARCore
import ARKit
import CoreGraphics
import CoreLocation
import Foundation
import RealityKit
import simd
import SwiftUI

// Import the shared model
import struct GeospatialExample.SavedARSession

/// Model object for using the Geospatial API and placing Geospatial anchors.
class GeospatialManager: NSObject, ObservableObject, CLLocationManagerDelegate {
  /// Different types of Geospatial anchors you can place with the app.
  enum AnchorType: Int {
    case geospatial = 0
    case terrain = 1
    case rooftop = 2
  }

  private enum Constants {
    /// Fill in your own API Key here.
    static let apiKey = "AIzaSyDcAvzEYUcByG9DFSflyE6jsbmplelEZ_Y"
    /// User defaults key for storing privacy notice acceptance.
    static let privacyNoticeUserDefaultsKey = "privacy_notice_acknowledged"
    /// User defaults key for storing saved anchors.
    static let savedAnchorsUserDefaultsKey = "anchors"
    /// User defaults key for storing saved anchor sessions.
    static let savedSessionsKey = "saved_ar_sessions"
    /// Maximum number of anchors you can place at one time.
    static let maxAnchorCount = 20
    /// Horizontal accuracy threshold (meters) for being considered localized with "high accuracy".
    static let horizontalAccuracyLowThreshold: CLLocationAccuracy = 10
    /// Horizontal accuracy threshold (meters) for being considered to lose "high accuracy"
    /// localization.
    static let horizontalAccuracyHighThreshold: CLLocationAccuracy = 20
    /// Orientation yaw accuracy threshold (degrees) for being considered localized with
    /// "high accuracy".
    static let orientationYawAccuracyLowThreshold: CLLocationDirectionAccuracy = 15
    /// Orientation yaw accuracy threshold (degrees) for being considered to lose "high accuracy"
    /// localization.
    static let orientationYawAccuracyHighThreshold: CLLocationDirectionAccuracy = 25
    /// Give up localizing with high accuracy after 3 minutes.
    static let localizationFailureTime: TimeInterval = 180
  }

  @Published var trackingLabel = ""
  @Published var statusLabel = ""
    
  @Published var selectedAnchorIdStatus = "NA"
    
  @Published var tapScreenVisible = false
  @Published var clearAnchorsVisible = false
  @Published var anchorModeVisible = false
  @Published var showPrivacyNotice = !UserDefaults.standard.bool(
    forKey: Constants.privacyNoticeUserDefaultsKey)
  @Published var showVPSUnavailableNotice = false
  @Published var anchorType = AnchorType.geospatial
    
    var selectedModel: String = "Maxwell_The_cat"
    var material: [String] = ["Default", "Image", "Video"]
    var selectedMaterialIndex: Int = 0
    var uploadImageURL: URL? = Bundle.main.url(forResource: "", withExtension: ".jpeg")
    var uploadVideoURL: URL? = Bundle.main.url(forResource: "", withExtension: "mp4")
    var uploadImage: UIImage? = UIImage(named: "")
    
    //------------------

  @Published var streetscapeGeometryEnabled = true {
    willSet {
      if newValue != streetscapeGeometryEnabled {
        toggleStreetscapeGeometry(enabled: newValue)
      }
    }
  }

  @Published var transparentGeometryEnabled = false
  @Published var invisibleGeometryEnabled = false

  let arView = ARView(frame: .zero, cameraMode: .ar, automaticallyConfigureSession: false)
  private var locationManager: CLLocationManager?
  private var garSession: GARSession?

  private var pendingFutures: [UUID: GARFuture] = [:] // incoming adding anchor(rooftop/ terrain anchor need someloading time)
  private var anchors: [GARAnchor] = [] 
  var anchorTypes: [UUID: AnchorType] = [:] //dic, UUID(create by app), Anchor Type (only 3 type)
  var earthTracking = false
  var highAccuracy = false
  private var addedSavedAnchors = false
  private var localizationFailed = false
  private var lastStartDate: Date? = nil
  private var resolveErrorMessage: String? = nil

  override init() {
    super.init()
    if !showPrivacyNotice {
      setupARSession()
    }
     
      
  }

  private func toggleStreetscapeGeometry(enabled: Bool) {
    guard let garSession else { return }
    let configuration = GARSessionConfiguration()
    configuration.geospatialMode = .enabled
    configuration.streetscapeGeometryMode = enabled ? .enabled : .disabled
    var error: NSError?
    garSession.setConfiguration(configuration, error: &error)
    if let error {
      print("Failed to toggle Streetscape Geometry configuration: \(error)")
    }
  }

  func toggleTransparentGeometry() {
    // If transparent is being enabled, turn off invisible mode
    if !transparentGeometryEnabled && invisibleGeometryEnabled {
      invisibleGeometryEnabled = false
    }
    
    transparentGeometryEnabled.toggle()
    
    // Update notification to send both visibility modes
    NotificationCenter.default.post(
      name: NSNotification.Name("updatePlaneTransparency"),
      object: ["transparent": transparentGeometryEnabled, 
               "invisible": invisibleGeometryEnabled]
    )
    
    statusLabel = transparentGeometryEnabled ? "Transparent geometry enabled" : "Colored geometry enabled"
  }

  func toggleInvisibleGeometry() {
    // If invisible is being enabled, turn off transparent mode
    if !invisibleGeometryEnabled && transparentGeometryEnabled {
      transparentGeometryEnabled = false
    }
    
    invisibleGeometryEnabled.toggle()
    
    // Update notification to send both visibility modes
    NotificationCenter.default.post(
      name: NSNotification.Name("updatePlaneTransparency"),
      object: ["transparent": transparentGeometryEnabled, 
               "invisible": invisibleGeometryEnabled]
    )
    
    statusLabel = invisibleGeometryEnabled ? "Geometry hidden" : "Geometry visible"
  }
    
  /// Called when the user taps on the `ARView` to place an anchor.
  ///
  /// - Parameter point: The point the user tapped on within the `ARView`'s coordinate space.
  func tapPoint(_ point: CGPoint) {
    guard let garSession, !localizationFailed,
      anchors.count + pendingFutures.count < Constants.maxAnchorCount
    else { return }

    guard
      let raycastQuery = arView.makeRaycastQuery(
        from: point, allowing: .existingPlaneGeometry, alignment: .horizontal)
    else { return }
    if streetscapeGeometryEnabled { //check if enabled street cap 
      do {
        let results = try garSession.raycastStreetscapeGeometry(
          origin: raycastQuery.origin, direction: raycastQuery.direction)
        guard let result = results.first else { return } //Create or get The object that this anchor will be attached to.
        let geospatialTransform = try garSession.geospatialTransform(
          transform: result.worldTransform)
          
          
        switch anchorType {
        case .geospatial:
          let anchor = try garSession.createAnchor(
            geometry: result.streetscapeGeometry, transform: result.worldTransform)
          // Don't save anchors on Streetscape Geometry between sessions.
          anchors.append(anchor)
          anchorTypes[anchor.identifier] = .geospatial
            
        case .terrain:
          addTerrainAnchor(
            coordinate: geospatialTransform.coordinate,
            eastUpSouthQTarget: simd_quaternion(0, 0, 0, 1), save: true)

        case .rooftop:
          addRooftopAnchor(
            coordinate: geospatialTransform.coordinate,
            eastUpSouthQTarget: simd_quaternion(0, 0, 0, 1), save: true)
        }


      } catch {
        print("Error adding anchor on StreetscapeGeometry: \(error)")
      }
    } else {
      let results = arView.session.raycast(raycastQuery)
      guard let result = results.first else { return }
      let geospatialTransform: GARGeospatialTransform
      do {
        geospatialTransform = try garSession.geospatialTransform(transform: result.worldTransform)
      } catch {
        print("Error converting transform to Geospatial transform: \(error)")
        return
      }
      switch anchorType {
      case .geospatial:
        addAnchor(
          coordinate: geospatialTransform.coordinate, altitude: geospatialTransform.altitude,
          eastUpSouthQTarget: geospatialTransform.eastUpSouthQTarget, save: true)

      case .terrain:
        addTerrainAnchor(
          coordinate: geospatialTransform.coordinate,
          eastUpSouthQTarget: geospatialTransform.eastUpSouthQTarget, save: true)
      case .rooftop:
        addRooftopAnchor(
          coordinate: geospatialTransform.coordinate,
          eastUpSouthQTarget: geospatialTransform.eastUpSouthQTarget, save: true)
      }
    }
      
  }
    /// Saves all current anchors with their transforms, models, and materials
    func saveAllCurrentAnchors() {
        // Create a unique session ID for this save
        let sessionId = UUID()
        
        // Create a session-specific key for storing anchors
        let sessionSpecificKey = "anchors_\(sessionId.uuidString)"
        
        var savedAnchors: [[String: Any]] = []// Create a fresh array for saving
        
        // Add session ID to the anchors
        UserDefaults.standard.set(sessionId.uuidString, forKey: "current_session_id")
            
            for (index, anchor) in anchors.enumerated() {
                guard let anchorType = anchorTypes[anchor.identifier] else { continue }
                
                // Get the geospatial transform for this anchor
                guard let garSession = self.garSession,
                      let geospatialTransform = try? garSession.geospatialTransform(transform: anchor.transform) else {
                    print("Failed to get geospatial transform for anchor \(anchor.identifier)")
                    continue
                }
                
                // Get model info for this anchor
                let modelInfo = getModelInfoForAnchor(uuid: anchor.identifier) ?? ["modelName": selectedModel, "materialIndex": selectedMaterialIndex]
                
                var anchorData: [String: Any] = [
                    "latitude": NSNumber(floatLiteral: geospatialTransform.coordinate.latitude),
                    "longitude": NSNumber(floatLiteral: geospatialTransform.coordinate.longitude),
                    "type": NSNumber(integerLiteral: anchorType.rawValue),
                    "x": NSNumber(floatLiteral: Double(geospatialTransform.eastUpSouthQTarget.vector[0])),
                    "y": NSNumber(floatLiteral: Double(geospatialTransform.eastUpSouthQTarget.vector[1])),
                    "z": NSNumber(floatLiteral: Double(geospatialTransform.eastUpSouthQTarget.vector[2])),
                    "w": NSNumber(floatLiteral: Double(geospatialTransform.eastUpSouthQTarget.vector[3])),
                    "modelName": modelInfo["modelName"] as? String ?? selectedModel,
                    "materialIndex": modelInfo["materialIndex"] as? Int ?? selectedMaterialIndex
                ]
                
                if anchorType == .geospatial {
                    anchorData["altitude"] = NSNumber(floatLiteral: geospatialTransform.altitude)
                }
            
            // Save media URLs if applicable
            if selectedMaterialIndex == 1 && uploadImageURL != nil { // Image material
                if let imageURL = uploadImageURL {
                    if let persistentURL = persistMediaFile(from: imageURL, withPrefix: "img_\(UUID().uuidString)") {
                        anchorData["imageURL"] = persistentURL.lastPathComponent
                    }
                }
            } else if selectedMaterialIndex == 2 && uploadVideoURL != nil { // Video material
                if let videoURL = uploadVideoURL {
                    if let persistentURL = persistMediaFile(from: videoURL, withPrefix: "video_\(UUID().uuidString)") {
                        anchorData["videoURL"] = persistentURL.lastPathComponent
                    }
                }
            }
            
            // Get entity transform
                if let entityTransform = getEntityTransformForAnchor(uuid: anchor.identifier) {
                    // Encode transform components as Data
                    let translationData = try? NSKeyedArchiver.archivedData(
                        withRootObject: [
                            entityTransform.translation.x,
                            entityTransform.translation.y,
                            entityTransform.translation.z
                        ],
                        requiringSecureCoding: false
                    )
                    
                    let scaleData = try? NSKeyedArchiver.archivedData(
                        withRootObject: [
                            entityTransform.scale.x,
                            entityTransform.scale.y,
                            entityTransform.scale.z
                        ],
                        requiringSecureCoding: false
                    )
                    
                    let rotationData = try? NSKeyedArchiver.archivedData(
                        withRootObject: [
                            entityTransform.rotation.vector.x,
                            entityTransform.rotation.vector.y,
                            entityTransform.rotation.vector.z,
                            entityTransform.rotation.vector.w
                        ],
                        requiringSecureCoding: false
                    )
                    
                    // Store encoded data
                    if let translationData = translationData {
                        anchorData["translation"] = translationData
                    }
                    
                    if let scaleData = scaleData {
                        anchorData["scale"] = scaleData
                    }
                    
                    if let rotationData = rotationData {
                        anchorData["rotation"] = rotationData
                    }
                    
                    // Custom entity ID
                    anchorData["entityUUID"] = anchor.identifier.uuidString
                }
            
            savedAnchors.append(anchorData)
        }
        
        // Save all anchors to UserDefaults with session-specific key
        UserDefaults.standard.setValue(savedAnchors, forKey: sessionSpecificKey)
        
        // Also save to the general key for backward compatibility
        UserDefaults.standard.setValue(savedAnchors, forKey: Constants.savedAnchorsUserDefaultsKey)
        
        // Provide feedback
        selectedAnchorIdStatus = "✅ Saved \(savedAnchors.count) anchors"
        
        // Return session ID for further use (like naming the session)
        NotificationCenter.default.post(
            name: NSNotification.Name("showSaveSessionDialog"), 
            object: nil, 
            userInfo: ["anchorCount": savedAnchors.count]
        )
    }
    private func saveAnchor(
      coordinate: CLLocationCoordinate2D, altitude: CLLocationDistance,
      eastUpSouthQTarget: simd_quatf, anchorType: AnchorType,
      uuid: UUID? = nil
    ) {
      var savedAnchors = (UserDefaults.standard.array(forKey: Constants.savedAnchorsUserDefaultsKey) as? [[String: Any]]) ?? []
        
      // Create basic anchor data
      var anchor: [String: Any] = [
        "latitude": NSNumber(floatLiteral: coordinate.latitude),
        "longitude": NSNumber(floatLiteral: coordinate.longitude),
        "type": NSNumber(integerLiteral: anchorType.rawValue),
        "x": NSNumber(floatLiteral: Double(eastUpSouthQTarget.vector[0])),
        "y": NSNumber(floatLiteral: Double(eastUpSouthQTarget.vector[1])),
        "z": NSNumber(floatLiteral: Double(eastUpSouthQTarget.vector[2])),
        "w": NSNumber(floatLiteral: Double(eastUpSouthQTarget.vector[3])),
        "modelName": selectedModel,
        "materialIndex": NSNumber(value: selectedMaterialIndex)
      ]
      
      if anchorType == .geospatial {
        anchor["altitude"] = NSNumber(floatLiteral: altitude)
      }
      
      // Save media URLs by copying the files to app documents directory
      if selectedMaterialIndex == 1 && uploadImageURL != nil { // Image material
        if let imageURL = uploadImageURL {
          if let persistentURL = persistMediaFile(from: imageURL, withPrefix: "img_\(UUID().uuidString)") {
            anchor["imageURL"] = persistentURL.lastPathComponent
          }
        }
      } else if selectedMaterialIndex == 2 && uploadVideoURL != nil { // Video material
        if let videoURL = uploadVideoURL {
          if let persistentURL = persistMediaFile(from: videoURL, withPrefix: "video_\(UUID().uuidString)") {
            anchor["videoURL"] = persistentURL.lastPathComponent
          }
        }
      }
      
      // Get entity transform if it exists
      if let uuid = uuid, let entityTransform = getEntityTransformForAnchor(uuid: uuid) {
        // Position
        anchor["posX"] = NSNumber(floatLiteral: Double(entityTransform.translation.x))
        anchor["posY"] = NSNumber(floatLiteral: Double(entityTransform.translation.y))
        anchor["posZ"] = NSNumber(floatLiteral: Double(entityTransform.translation.z))
        
        // Scale
        anchor["scaleX"] = NSNumber(floatLiteral: Double(entityTransform.scale.x))
        anchor["scaleY"] = NSNumber(floatLiteral: Double(entityTransform.scale.y))
        anchor["scaleZ"] = NSNumber(floatLiteral: Double(entityTransform.scale.z))
        
        // Rotation (quaternion)
        anchor["rotX"] = NSNumber(floatLiteral: Double(entityTransform.rotation.vector.x))
        anchor["rotY"] = NSNumber(floatLiteral: Double(entityTransform.rotation.vector.y))
        anchor["rotZ"] = NSNumber(floatLiteral: Double(entityTransform.rotation.vector.z))
        anchor["rotW"] = NSNumber(floatLiteral: Double(entityTransform.rotation.vector.w))
        
        // Custom entity ID
        anchor["entityUUID"] = uuid.uuidString
      }
      
      savedAnchors.append(anchor)
      UserDefaults.standard.setValue(savedAnchors, forKey: Constants.savedAnchorsUserDefaultsKey)
    }
    
    private func getModelInfoForAnchor(uuid: UUID) -> [String: Any]? {
        // Send a notification to request model info and wait for response
        let semaphore = DispatchSemaphore(value: 0)
        var modelInfo: [String: Any]? = nil
        
        NotificationCenter.default.post(
            name: NSNotification.Name("requestModelInfoForAnchor"),
            object: uuid
        )
        
        let observer = NotificationCenter.default.addObserver(
            forName: NSNotification.Name("modelInfoResponse"),
            object: nil,
            queue: .main
        ) { notification in
            if let userInfo = notification.userInfo,
               let responseUUID = userInfo["uuid"] as? UUID,
               responseUUID == uuid {
                modelInfo = [
                    "modelName": userInfo["modelName"] as? String ?? "bababooey_Cat",
                    "materialIndex": userInfo["materialIndex"] as? Int ?? 0
                ]
                semaphore.signal()
            }
        }
        
        let _ = semaphore.wait(timeout: .now() + 0.5)
        NotificationCenter.default.removeObserver(observer)
        
        return modelInfo
    }
    func reloadSavedAnchors() {
        // Only proceed if we have earth tracking
        guard earthTracking else {
            selectedAnchorIdStatus = "⚠️ Cannot reload - waiting for localization"
            return
        }
        
        // 1. Clear current anchors
        clearSelectedAnchors(uuid: nil)  // Clear all anchors
        
        // 2. Add saved anchors
        // Clear any pending futures
        for (_, future) in pendingFutures {
            future.cancel()
        }
        pendingFutures.removeAll()
        
        // Load saved anchors
        addSavedAnchors()
        addedSavedAnchors = true
        
        // Provide feedback
        selectedAnchorIdStatus = "🔄 Reloaded saved anchors"
    }
    
    // Load a specific session by ID
    func loadSpecificSession(sessionId: UUID) {
        // Only proceed if we have earth tracking
        guard earthTracking else {
            selectedAnchorIdStatus = "⚠️ Cannot load session - waiting for localization"
            return
        }
        
        // Store the current session ID
        UserDefaults.standard.set(sessionId.uuidString, forKey: "current_session_id")
        
        // Clear current anchors
        clearSelectedAnchors(uuid: nil)
        
        // Load anchors from the session-specific key
        let sessionKey = "anchors_\(sessionId.uuidString)"
        addSavedAnchors(fromKey: sessionKey)
        
        // Update status
        selectedAnchorIdStatus = "✅ Loaded session"
    }
    
    // Save current session with a name and description
    func saveNamedSession(name: String, description: String) {
        // Get the current session ID
        guard let sessionIdString = UserDefaults.standard.string(forKey: "current_session_id"),
              let sessionId = UUID(uuidString: sessionIdString) else {
            selectedAnchorIdStatus = "⚠️ No current session to save"
            return
        }
        
        // Count anchors in this session
        let anchorCount = anchors.count
        
        // Create SavedARSession object
        let savedSession = SavedARSession(
            id: sessionId,
            name: name,
            dateCreated: Date(),
            description: description,
            anchorCount: anchorCount
        )
        
        // Load existing sessions
        var sessions = [SavedARSession]()
        if let data = UserDefaults.standard.data(forKey: "saved_ar_sessions") {
            if let decoded = try? JSONDecoder().decode([SavedARSession].self, from: data) {
                sessions = decoded
            }
        }
        
        // Check if session with this ID already exists
        if let index = sessions.firstIndex(where: { $0.id == sessionId }) {
            // Update existing session
            sessions[index] = savedSession
        } else {
            // Add new session
            sessions.append(savedSession)
        }
        
        // Save the updated sessions
        if let encoded = try? JSONEncoder().encode(sessions) {
            UserDefaults.standard.set(encoded, forKey: "saved_ar_sessions")
        }
        
        selectedAnchorIdStatus = "✅ Saved session: \(name)"
    }
    private func persistMediaFile(from url: URL, withPrefix prefix: String) -> URL? {
      let fileManager = FileManager.default
      guard let documentsDirectory = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first else {
        return nil
      }
      
      let fileName = prefix + "." + url.pathExtension
      let destinationURL = documentsDirectory.appendingPathComponent(fileName)
      
      // Remove any existing file
      try? fileManager.removeItem(at: destinationURL)
      
      do {
        try fileManager.copyItem(at: url, to: destinationURL)
        print("File saved to \(destinationURL)")
        return destinationURL
      } catch {
        print("Failed to save file: \(error)")
        return nil
      }
    }
    private func loadMediaFile(named fileName: String, forType type: String) {
      let fileManager = FileManager.default
      guard let documentsDirectory = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first else {
        return
      }
      
      let fileURL = documentsDirectory.appendingPathComponent(fileName)
      
      if fileManager.fileExists(atPath: fileURL.path) {
        if type == "image" {
          uploadImageURL = fileURL
          uploadImage = UIImage(contentsOfFile: fileURL.path)
        } else if type == "video" {
          uploadVideoURL = fileURL
        }
      }
    }
    private func addSavedAnchors(fromKey key: String = Constants.savedAnchorsUserDefaultsKey) {
      let savedAnchors =
        (UserDefaults.standard.array(forKey: key)
          as? [[String: Any]]) ?? []
          
      for anchor in savedAnchors {
        // Ignore the stored anchors that contain heading for backwards-compatibility.
        if anchor["heading"] != nil {
          continue
        }
        
        let coordinate = CLLocationCoordinate2D(
          latitude: (anchor["latitude"] as? NSNumber)?.doubleValue ?? 0,
          longitude: (anchor["longitude"] as? NSNumber)?.doubleValue ?? 0)
          
        let eastUpSouthQTarget = simd_quaternion(
          (anchor["x"] as? NSNumber)?.floatValue ?? 0,
          (anchor["y"] as? NSNumber)?.floatValue ?? 0,
          (anchor["z"] as? NSNumber)?.floatValue ?? 0,
          (anchor["w"] as? NSNumber)?.floatValue ?? 0)
          
        guard let anchorType = AnchorType(rawValue: (anchor["type"] as? NSNumber)?.intValue ?? 0) else { continue }
        
        // Load saved model and material information
        if let modelName = anchor["modelName"] as? String {
          selectedModel = modelName
        }
        
        if let materialIndex = anchor["materialIndex"] as? NSNumber {
          selectedMaterialIndex = materialIndex.intValue
        }
        
        // Load saved media files if they exist
        if let imageFileName = anchor["imageURL"] as? String {
          loadMediaFile(named: imageFileName, forType: "image")
        }
        
        if let videoFileName = anchor["videoURL"] as? String {
          loadMediaFile(named: videoFileName, forType: "video")
        }
        
        // Extract entity transform if available
        var entityTransform: EntityTransform? = nil
        
          if let translationData = anchor["translation"] as? Data,
             let scaleData = anchor["scale"] as? Data,
             let rotationData = anchor["rotation"] as? Data {
              
              if let translationArray = try? NSKeyedUnarchiver.unarchiveTopLevelObjectWithData(translationData) as? [Float],
                 let scaleArray = try? NSKeyedUnarchiver.unarchiveTopLevelObjectWithData(scaleData) as? [Float],
                 let rotationArray = try? NSKeyedUnarchiver.unarchiveTopLevelObjectWithData(rotationData) as? [Float],
                 translationArray.count == 3,
                 scaleArray.count == 3,
                 rotationArray.count == 4 {
                  
                  let position = SIMD3<Float>(translationArray[0], translationArray[1], translationArray[2])
                  let scale = SIMD3<Float>(scaleArray[0], scaleArray[1], scaleArray[2])
                  let rotation = simd_quatf(vector: SIMD4<Float>(
                      rotationArray[0], rotationArray[1], rotationArray[2], rotationArray[3]
                  ))
                  
                  entityTransform = EntityTransform(position: position, scale: scale, rotation: rotation)
              }
          }
        
        // Create the notification with entity transform
        var userInfo: [String: Any] = [
            "modelName": selectedModel,
            "materialType": material[selectedMaterialIndex]
        ]
        
        if let transform = entityTransform {
            userInfo["entityTransform"] = transform
        }
        
        if let entityUUID = anchor["entityUUID"] as? String {
            userInfo["entityUUID"] = entityUUID
        }
        
        // Send notification with model, material, and transform info
        NotificationCenter.default.post(
            name: NSNotification.Name("modelSelectionForNextAnchor"),
            object: nil,
            userInfo: userInfo
        )
        
        // Create the anchor
        switch anchorType {
        case .geospatial:
          let altitude = (anchor["altitude"] as? NSNumber)?.doubleValue ?? 0
          addAnchor(
            coordinate: coordinate, altitude: altitude, eastUpSouthQTarget: eastUpSouthQTarget,
            save: false)
        case .terrain:
          addTerrainAnchor(
            coordinate: coordinate, eastUpSouthQTarget: eastUpSouthQTarget, save: false)
        case .rooftop:
          addRooftopAnchor(
            coordinate: coordinate, eastUpSouthQTarget: eastUpSouthQTarget, save: false)
        }
      }
    }// this method load saved anchor from phone and cast add back depends on type.
    private func getEntityTransformForAnchor(uuid: UUID) -> Transform? {
        // Post notification to request transform and wait for response
        let semaphore = DispatchSemaphore(value: 0)
        var entityTransform: Transform?
        
        NotificationCenter.default.post(
            name: NSNotification.Name("requestEntityTransform"),
            object: uuid
        )
        
        // Set up observer for response
        let observer = NotificationCenter.default.addObserver(
            forName: NSNotification.Name("entityTransformResponse"),
            object: nil,
            queue: .main
        ) { notification in
            if let userInfo = notification.userInfo,
               let responseUUID = userInfo["uuid"] as? UUID,
               responseUUID == uuid,
               let transform = userInfo["transform"] as? Transform {
                entityTransform = transform
                semaphore.signal()
            }
        }
        
        // Wait for response with timeout
        let _ = semaphore.wait(timeout: .now() + 0.5)
        NotificationCenter.default.removeObserver(observer)
        
        return entityTransform
    }
  private func addAnchor(
    coordinate: CLLocationCoordinate2D, altitude: CLLocationDistance,
    eastUpSouthQTarget: simd_quatf, save: Bool
  ) {
    guard let garSession else { return }
    do {
      let anchor = try garSession.createAnchor(
        coordinate: coordinate, altitude: altitude, eastUpSouthQAnchor: eastUpSouthQTarget)
      anchors.append(anchor)
      anchorTypes[anchor.identifier] = .geospatial
      if save {
        saveAnchor(
          coordinate: coordinate, altitude: altitude, eastUpSouthQTarget: eastUpSouthQTarget,
          anchorType: .geospatial)
      }
    } catch {
      print("Error adding anchor: \(error)")
      return
    }
  }

  private static func string(from terrainState: GARTerrainAnchorState) -> String {
    switch terrainState {
    case .none:
      return "None"
    case .success:
      return "Success"
    case .errorInternal:
      return "ErrorInternal"
    case .errorNotAuthorized:
      return "ErrorNotAuthorized"
    case .errorUnsupportedLocation:
      return "ErrorUnsupportedLocation"
    default:
      // Not handling any deprecated values that will never be returned.
      return "Unknown"
    }
  }
    //this method show the anchor state and turn into string, called by addTerrainAnchor to show the reason of error

  private func addTerrainAnchor(
    coordinate: CLLocationCoordinate2D, eastUpSouthQTarget: simd_quatf, save: Bool
  ) {
    guard let garSession else { return }
    do {
      let futureId = UUID()
      pendingFutures[futureId] = try garSession.createAnchorOnTerrain(
        coordinate: coordinate, altitudeAboveTerrain: 0, eastUpSouthQAnchor: eastUpSouthQTarget
      ) { anchor, terrainState in
        self.pendingFutures.removeValue(forKey: futureId)
        guard terrainState == .success, let anchor else {
          self.resolveErrorMessage =
            "Error resolving terrain anchor: \(GeospatialManager.string(from: terrainState))"
          return
        }
        self.anchors.append(anchor)
        self.anchorTypes[anchor.identifier] = .terrain
        if save {
          self.saveAnchor(
            coordinate: coordinate, altitude: 0, eastUpSouthQTarget: eastUpSouthQTarget,
            anchorType: .terrain)
        }
      }
    } catch let error as NSError {
      print("Error adding terrain anchor: \(error)")
      if error.code == GARSessionError.resourceExhausted.rawValue {
        statusLabel =
          "Too many terrain and rooftop anchors have already been held. "
          + "Clear all anchors to create new ones."
      }
    }
  }

  private static func string(from rooftopState: GARRooftopAnchorState) -> String {
    switch rooftopState {
    case .none:
      return "None"
    case .success:
      return "Success"
    case .errorInternal:
      return "ErrorInternal"
    case .errorNotAuthorized:
      return "ErrorNotAuthorized"
    case .errorUnsupportedLocation:
      return "ErrorUnsupportedLocation"
    @unknown default:
      return "Unknown"
    }
  }
    //this method show the anchor state and turn into string, called by addRooftopAnchor to show the reason of error

  private func addRooftopAnchor(
    coordinate: CLLocationCoordinate2D, eastUpSouthQTarget: simd_quatf, save: Bool
  ) {
    guard let garSession else { return }
    do {
      let futureId = UUID()
      pendingFutures[futureId] = try garSession.createAnchorOnRooftop(
        coordinate: coordinate, altitudeAboveRooftop: 0, eastUpSouthQAnchor: eastUpSouthQTarget
      ) { anchor, rooftopState in
        self.pendingFutures.removeValue(forKey: futureId)
        guard rooftopState == .success, let anchor else {
          self.resolveErrorMessage =
            "Error resolving rooftop anchor: \(GeospatialManager.string(from: rooftopState))"
          return
        }
        self.anchors.append(anchor)
        self.anchorTypes[anchor.identifier] = .rooftop
        if save {
          self.saveAnchor(
            coordinate: coordinate, altitude: 0, eastUpSouthQTarget: eastUpSouthQTarget,
            anchorType: .rooftop)
        }
      }
    } catch let error as NSError {
      print("Error adding rooftop anchor: \(error)")
      if error.code == GARSessionError.resourceExhausted.rawValue {
        statusLabel =
          "Too many terrain and rooftop anchors have already been held. "
          + "Clear all anchors to create new ones."
      }
    }
  }
    func createEntityAtTapLocation(_ location: CGPoint, modelName: String, materialType: String) {
        // Store selection *before* creating the anchor
            self.selectedModel = modelName
            
            // Send notification with selection info
            NotificationCenter.default.post(
                name: NSNotification.Name("modelSelectionForNextAnchor"),
                object: nil,
                userInfo: ["modelName": modelName, "materialType": materialType]
            )
            
            // Create the anchor with the selected model info
            tapPoint(location)
            selectedAnchorIdStatus = "📌 Creating anchor with model: \(modelName), material: \(materialType)"
    }
  /// Called when the user taps the button to clear all anchors. Removes all anchors from the
  /// session and clears stored anchors.

func clearSelectedAnchors(uuid: UUID? = nil) {
    guard let garSession else { return }
    
    // If a specific UUID is provided, only remove that anchor
    if let uuid = uuid {
        // Check if there's a pending future for this anchor
        if let future = pendingFutures[uuid] {
            future.cancel()
            pendingFutures.removeValue(forKey: uuid)
            selectedAnchorIdStatus = "Cancelled pending anchor"
            return
        }
        
        // Find and remove the anchor with this UUID
        if let index = anchors.firstIndex(where: { $0.identifier == uuid }) {
            let anchor = anchors[index]
            garSession.remove(anchor)
            anchors.remove(at: index)
            anchorTypes.removeValue(forKey: uuid)
            selectedAnchorIdStatus = "Removed selected anchor"
        }
    } else {
        selectedAnchorIdStatus = "No anchor specified to remove"
    }
    // Note: This doesn't remove anchors from UserDefaults to maintain persistence between sessions
    // To also remove from storage, you would need to:
    // 1. Load the current saved anchors
    // 2. Filter out the one with the matching UUID
    // 3. Save the filtered list back to UserDefaults
}

  func clearAllAnchors() {
    for (_, future) in pendingFutures {
      future.cancel()
    }
    pendingFutures.removeAll()
    for anchor in anchors {
      garSession?.remove(anchor)
    }
    anchors.removeAll()
    anchorTypes.removeAll()
    UserDefaults.standard.removeObject(forKey: Constants.savedAnchorsUserDefaultsKey)
  }

  private func updateLocalizationState(_ garFrame: GARFrame) {
    guard let earth = garFrame.earth, let lastStartDate else { return }

    if earth.earthState != .enabled {
      localizationFailed = true
      return
    }

    guard let geospatialTransform = earth.cameraGeospatialTransform,
      earth.trackingState == .tracking
    else {
      earthTracking = false
      return
    }

    earthTracking = true
    let now = Date()

    if highAccuracy {
      if geospatialTransform.horizontalAccuracy > Constants.horizontalAccuracyHighThreshold
        || geospatialTransform.orientationYawAccuracy
          > Constants.orientationYawAccuracyHighThreshold
      {
        highAccuracy = false
        self.lastStartDate = now
      }
      return
    }

    if geospatialTransform.horizontalAccuracy < Constants.horizontalAccuracyLowThreshold
      && geospatialTransform.orientationYawAccuracy < Constants.orientationYawAccuracyLowThreshold
    {
      highAccuracy = true
      if !addedSavedAnchors {
        addSavedAnchors()
        addedSavedAnchors = true
      }
    } else if now.timeIntervalSince(lastStartDate) >= Constants.localizationFailureTime {
      localizationFailed = true
    }
  }

  private static func string(from earthState: GAREarthState) -> String {
    switch earthState {
    case .errorInternal:
      return "ERROR_INTERNAL"
    case .errorNotAuthorized:
      return "ERROR_NOT_AUTHORIZED"
    case .errorResourceExhausted:
      return "ERROR_RESOURCE_EXHAUSTED"
    default:
      return "ENABLED"
    }
  }
    
private func updateSelectedAnchor(_ garFrame: GARFrame){
    
}
    //..anchor will be selected once it is added, user can change the 3d object

  private func updateTrackingLabel(_ garFrame: GARFrame) {
    guard let earth = garFrame.earth else { return }

    if localizationFailed {
      if earth.earthState != .enabled {
        trackingLabel = "Bad EarthState: \(GeospatialManager.string(from: earth.earthState))"
      } else {
        trackingLabel = ""
      }
      return
    }

    guard let geospatialTransform = earth.cameraGeospatialTransform,
      earth.trackingState == .tracking
    else {
      trackingLabel = "Not tracking."
      return
    }

    trackingLabel = String(
      format:
        "LAT/LONG: %.6f°, %.6f°\n    ACCURACY: %.2fm\nALTITUDE: %.2fm\n    ACCURACY: %.2fm\n"
        + "ORIENTATION: [%.1f, %.1f, %.1f, %.1f]\n    YAW ACCURACY: %.1f°",
      arguments: [
        geospatialTransform.coordinate.latitude, geospatialTransform.coordinate.longitude,
        geospatialTransform.horizontalAccuracy, geospatialTransform.altitude,
        geospatialTransform.verticalAccuracy, geospatialTransform.eastUpSouthQTarget.vector[0],
        geospatialTransform.eastUpSouthQTarget.vector[1],
        geospatialTransform.eastUpSouthQTarget.vector[2],
        geospatialTransform.eastUpSouthQTarget.vector[3],
        geospatialTransform.orientationYawAccuracy,
      ])
  }

  private func updateStatusLabelAndButtons(_ garFrame: GARFrame) {
    if localizationFailed {
      statusLabel = "Localization not possible.\nClose and open the app to restart."
      tapScreenVisible = false
      clearAnchorsVisible = false
      anchorModeVisible = false
      return
    }

    if !earthTracking {
      statusLabel = "Localizing your device to set anchor."
      tapScreenVisible = false
      clearAnchorsVisible = false
      return
    }

    if !highAccuracy {
      statusLabel = "Point your camera at buildings, stores, and signs near you."
      tapScreenVisible = false
      clearAnchorsVisible = false
      return
    }

    let anchorCount = anchors.count + pendingFutures.count

    if let resolveErrorMessage {
      statusLabel = resolveErrorMessage
    } else if anchors.isEmpty {
      statusLabel = "Localization complete."
    } else {
      statusLabel = "Num anchors: \(anchorCount)/\(Constants.maxAnchorCount)"
    }

    clearAnchorsVisible = (anchorCount > 0)
    tapScreenVisible = (anchorCount < Constants.maxAnchorCount)
    anchorModeVisible = true
  }

  /// Feeds the latest `ARFrame` to the `GARSession` and updates the UI state.
  func update(_ frame: ARFrame) -> GARFrame? {   //using this to update garSession Data, ARView use this to update model 
    guard let garSession, !localizationFailed else { return nil }
    guard let garFrame = try? garSession.update(frame) else { return nil }

    updateLocalizationState(garFrame)
    updateTrackingLabel(garFrame)
    updateStatusLabelAndButtons(garFrame)

    return garFrame
  }

  /// Called when the user accepts the privacy notice.
  func acceptPrivacyNotice() {
    UserDefaults.standard.setValue(true, forKey: Constants.privacyNoticeUserDefaultsKey)
    setupARSession()
  }

  private func setupARSession() {
    let configuration = ARWorldTrackingConfiguration()
    configuration.worldAlignment = .gravityAndHeading
    // Optional. It will help the dynamic alignment of terrain anchors on ground.
    configuration.planeDetection = .horizontal
    arView.session.run(configuration)

    locationManager = CLLocationManager()
    // This will cause `locationManagerDidChangeAuthorization()` to be called asynchronously on the
    // main thread. After obtaining location permission, we will set up the ARCore session.
    locationManager?.delegate = self
  }

  private func setErrorStatus(_ message: String) {
    statusLabel = message
    tapScreenVisible = false
    clearAnchorsVisible = false
  }

  func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
    switch manager.authorizationStatus {
    case .authorizedAlways, .authorizedWhenInUse:
      if manager.accuracyAuthorization != .fullAccuracy {
        setErrorStatus("Location permission not granted with full accuracy.")
        return
      }
      setupGARSession()
      // Request device location for checking VPS availability.
      manager.requestLocation()
    case .notDetermined:
      // The app is responsible for obtaining the location permission prior to configuring the
      // ARCore session. ARCore will not cause the location permission system prompt.
      manager.requestWhenInUseAuthorization()
    default:
      setErrorStatus("Location permission denied or restricted.")
    }
  }

  func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
    if let location = locations.last, let garSession {
      garSession.checkVPSAvailability(coordinate: location.coordinate) { availability in
        if availability != .available {
          self.showVPSUnavailableNotice = true
        }
      }
    }
  }

  func locationManager(_ manager: CLLocationManager, didFailWithError error: any Error) {
    print("Location manager failed: \(error)")
  }

  private func setupGARSession() {
    guard garSession == nil else { return }

    let session: GARSession
    do {
      session = try GARSession(apiKey: Constants.apiKey, bundleIdentifier: nil)
    } catch let error as NSError {
      setErrorStatus("Failed to create GARSession: \(error.code)")
      return
    }

    if !session.isGeospatialModeSupported(.enabled) {
      setErrorStatus("The Geospatial API is not supported on this device.")
      return
    }

    let configuration = GARSessionConfiguration()
    configuration.geospatialMode = .enabled
    configuration.streetscapeGeometryMode = streetscapeGeometryEnabled ? .enabled : .disabled
    var error: NSError?
    session.setConfiguration(configuration, error: &error)
    if let error {
      setErrorStatus("Failed to configure GARSession: \(error.code)")
    }

    garSession = session
    lastStartDate = Date()
  }

  func enlargeSelectedEntity() {
    NotificationCenter.default.post(name: NSNotification.Name("enlargeSelectedEntity"), object: nil)
//    selectedAnchorIdStatus = "Attempting to enlarge entity..."
  }

  func shrinkSelectedEntity() {
    NotificationCenter.default.post(name: NSNotification.Name("shrinkSelectedEntity"), object: nil)
//    selectedAnchorIdStatus = "Attempting to shrink entity..."
  }

  func moveSelectedEntityUp() {
    NotificationCenter.default.post(name: NSNotification.Name("moveSelectedEntityUp"), object: nil)
//    selectedAnchorIdStatus = "Attempting to move entity up..."
  }

  func moveSelectedEntityDown() {
    NotificationCenter.default.post(name: NSNotification.Name("moveSelectedEntityDown"), object: nil)
//    selectedAnchorIdStatus = "Attempting to move entity down..."
  }

  func resetSelectedEntityTransformations() {
    NotificationCenter.default.post(name: NSNotification.Name("resetSelectedEntityTransformations"), object: nil)
//    selectedAnchorIdStatus = "Attempting to reset entity transformations..."
  }

  func removeAllEntities() {
    NotificationCenter.default.post(name: NSNotification.Name("removeAllEntities"), object: nil)
  }

  func moveSelectedEntityRight() {
    NotificationCenter.default.post(name: NSNotification.Name("moveSelectedEntityRight"), object: nil)
  }

  func moveSelectedEntityLeft() {
    NotificationCenter.default.post(name: NSNotification.Name("moveSelectedEntityLeft"), object: nil)
  }

  func moveSelectedEntityForward() {
    NotificationCenter.default.post(name: NSNotification.Name("moveSelectedEntityForward"), object: nil)
  }

  func moveSelectedEntityBackward() {
    NotificationCenter.default.post(name: NSNotification.Name("moveSelectedEntityBackward"), object: nil)
  }

  func rotateSelectedEntityYLeft() {
    NotificationCenter.default.post(name: NSNotification.Name("rotateSelectedEntityYLeft"), object: nil)
}

func rotateSelectedEntityYRight() {
    NotificationCenter.default.post(name: NSNotification.Name("rotateSelectedEntityYRight"), object: nil)
}

// Add these methods to post notifications for X and Z axis rotations
func rotateSelectedEntityXLeft() {
    NotificationCenter.default.post(name: NSNotification.Name("rotateSelectedEntityXLeft"), object: nil)
}

func rotateSelectedEntityXRight() {
    NotificationCenter.default.post(name: NSNotification.Name("rotateSelectedEntityXRight"), object: nil)
}

func rotateSelectedEntityZLeft() {
    NotificationCenter.default.post(name: NSNotification.Name("rotateSelectedEntityZLeft"), object: nil)
}

func rotateSelectedEntityZRight() {
    NotificationCenter.default.post(name: NSNotification.Name("rotateSelectedEntityZRight"), object: nil)
}

func invokeEntityAnimation() {
    NotificationCenter.default.post(name: NSNotification.Name("invokeEntityAnimation"), object: nil)
}

// Add a method to remove a selected entity by posting a notification
func removeSelectedEntity() {
//    NotificationCenter.default.post(name: NSNotification.Name("removeSelectedEntity"), object: nil)
    // First post notification for the coordinator to remove the visual entity
    NotificationCenter.default.post(name: NSNotification.Name("removeSelectedEntity"), object: nil)
    
    // Then, when the coordinator handles the notification, it should tell us the selected anchor ID
    // We'll set up an observer for when that happens
    NotificationCenter.default.addObserver(forName: NSNotification.Name("entityRemoved"), object: nil, queue: .main) { [weak self] notification in
        if let anchorId = notification.object as? UUID {
            self?.clearSelectedAnchors(uuid: anchorId)
        }
        NotificationCenter.default.removeObserver(self!, name: NSNotification.Name("entityRemoved"), object: nil)
    }
}
}


struct EntityTransform {
    var position: SIMD3<Float>
    var scale: SIMD3<Float>
    var rotation: simd_quatf
}

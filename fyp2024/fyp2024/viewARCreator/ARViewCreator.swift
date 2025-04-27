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
import RealityKit
import SwiftUI
import simd
import UIKit
import AVFoundation

/// SwiftUI wrapper for an `ARView` and all rendering code.
struct ARViewCreator: UIViewRepresentable {
  let manager: GeospatialManager
    class VideoLooperRegistry {
        static let shared = VideoLooperRegistry()
        private var loopers: [URL: AVPlayerLooper] = [:]
        
        func register(looper: AVPlayerLooper, forURL url: URL) {
            loopers[url] = looper
        }
    }
  /// Coordinator to act as `ARSessionDelegate` for `ARView`.
    class Coordinator: NSObject, ARSessionDelegate, UIGestureRecognizerDelegate {
    private enum Constants {
      /// Name of USDZ file to load Geospatial marker model from.
      static let geospatialMarkerName = "geospatial_marker"
      /// Material for terrain mesh.
      static let terrainMaterial = UnlitMaterial(
        color: UIColor(red: 0, green: 0.5, blue: 0, alpha: 0.7))//leaf like green
      /// Material for rendered planes.
      static let planeMaterial = UnlitMaterial(
        color: UIColor(red: 0, green: 0, blue: 1, alpha: 0.7))//ocean blue

      /// Transparent material for terrain mesh.
        static let transparentTerrainMaterial: RealityKit.Material = {
            var material = SimpleMaterial(color: .clear, isMetallic: false)
            material.roughness = 1.0
            return material
        }()
        
      /// Transparent material for buildings.
        static let transparentBuildingMaterial: RealityKit.Material = {
            var material = SimpleMaterial(color: .clear, isMetallic: false)
            material.roughness = 1.0
            return material
        }()
        
        static let transparentplaneMaterial: RealityKit.Material = {
            var material = SimpleMaterial(color: .clear, isMetallic: false)
            material.roughness = 1.0
            return material
        }()
        
      /// Invisible material for terrain mesh.
      static let invisibleTerrainMaterial: RealityKit.Material = {
          return OcclusionMaterial()
      }()
      
      /// Invisible material for buildings.
      static let invisibleBuildingMaterial: RealityKit.Material = {
          return OcclusionMaterial()
      }()
      
      static let invisiblePlaneMaterial: RealityKit.Material = {
          return OcclusionMaterial()
      }()

      static func textureName(anchorType: GeospatialManager.AnchorType) -> String {
        return anchorType == .geospatial ? "spatial-marker-baked" : "spatial-marker-yellow"
      }

        static func randomBuildingMaterial(transparent: Bool = false, invisible: Bool = false) -> RealityKit.Material {
        if invisible {
          return invisibleBuildingMaterial
        }
        if transparent {
          return transparentBuildingMaterial
        }
        
        let colors = [
          UIColor(red: 0.7, green: 0, blue: 0.7, alpha: 0.8),//weird purple
          UIColor(red: 0.7, green: 0.7, blue: 0, alpha: 0.8),//weird shit yellow
          UIColor(red: 0, green: 0.7, blue: 0.7, alpha: 0.8),//weird sky like blue
        ]
        return UnlitMaterial(color: colors.randomElement()!)
      }
    }

    private let manager: GeospatialManager
    private var worldOrigin = AnchorEntity(world: matrix_identity_float4x4)
    
    private var streetscapeGeometryModels: [UUID: ModelEntity] = [:]
    private var planeModels: [UUID: ModelEntity] = [:]
    private var animatingEntities: Set<UUID> = []
    
    private var anchorModels: [UUID: ModelEntity] = [:]
    private var entityModelNames: [UUID: String] = [:]
    private var entityMaterialIndices: [UUID: Int] = [:]
        
    static var resolution: CGAffineTransform? = nil
    static var defaultColor = UIColor.white

    @Published var selectedAnchorId: UUID? = nil
    @Published var selectedEntity: ModelEntity? = nil
        
    private var nextModelName: String?
    private var nextMaterialType: String = "Default"
    private var nextEntityTransform: EntityTransform?  // Add this
    private var nextEntityUUID: UUID?
        
    private var originalScales: [UUID: SIMD3<Float>] = [:]
    private var originalPositions: [UUID: SIMD3<Float>] = [:]
    private var originalRotations: [UUID: simd_quatf] = [:]
    private var scaleModificationCount = 0
    private var wasLastTransparentMode = false
    private var wasLastInvisibleMode = false
            //------------

    init(_ manager: GeospatialManager) {
      self.manager = manager
      super.init()
      manager.arView.session.delegate = self
      manager.arView.scene.addAnchor(worldOrigin)
        
        
      let tapGesture = UITapGestureRecognizer(target: self, action: #selector(handleTap(sender:)))
      manager.arView.addGestureRecognizer(tapGesture)
      let pinch = UIPinchGestureRecognizer(target: self, action: #selector(handlePinch(_:)))
      pinch.delegate = self
      manager.arView.addGestureRecognizer(pinch)
      let drag = UIPanGestureRecognizer(target: self, action: #selector(handleDrag(_:)))
      drag.delegate = self
      drag.minimumNumberOfTouches = 1
      drag.maximumNumberOfTouches = 1
      manager.arView.addGestureRecognizer(drag)
      NotificationCenter.default.addObserver(
                self,
                selector: #selector(handleRequestModelInfo(_:)),
                name: NSNotification.Name("requestModelInfoForAnchor"),
                object: nil
            )
      NotificationCenter.default.addObserver(
            self,
            selector: #selector(handleRequestEntityTransform(_:)),
            name: NSNotification.Name("requestEntityTransform"),
            object: nil
      )
      NotificationCenter.default.addObserver(
                    self,
                    selector: #selector(handleModelSelection(_:)),
                    name: NSNotification.Name("modelSelectionForNextAnchor"),
                    object: nil
                )
      NotificationCenter.default.addObserver(
          self,
          selector: #selector(handleEnlargeEntity),
          name: NSNotification.Name("enlargeSelectedEntity"),
          object: nil
      )
      
      NotificationCenter.default.addObserver(
          self,
          selector: #selector(handleShrinkEntity),
          name: NSNotification.Name("shrinkSelectedEntity"),
          object: nil
      )
      
      NotificationCenter.default.addObserver(
          self,
          selector: #selector(handleMoveEntityUp),
          name: NSNotification.Name("moveSelectedEntityUp"),
          object: nil
      )
      
      NotificationCenter.default.addObserver(
          self,
          selector: #selector(handleMoveEntityDown),
          name: NSNotification.Name("moveSelectedEntityDown"),
          object: nil
      )
      
      NotificationCenter.default.addObserver(
          self,
          selector: #selector(handleResetEntityTransformations),
          name: NSNotification.Name("resetSelectedEntityTransformations"),
          object: nil
      )
      
      NotificationCenter.default.addObserver(
          self,
          selector: #selector(handleRemoveAllEntities),
          name: NSNotification.Name("removeAllEntities"),
          object: nil
      )
      
      NotificationCenter.default.addObserver(
          self,
          selector: #selector(handleMoveEntityRight),
          name: NSNotification.Name("moveSelectedEntityRight"),
          object: nil
      )

      NotificationCenter.default.addObserver(
          self,
          selector: #selector(handleMoveEntityLeft),
          name: NSNotification.Name("moveSelectedEntityLeft"),
          object: nil
      )

      NotificationCenter.default.addObserver(
          self,
          selector: #selector(handleMoveEntityForward),
          name: NSNotification.Name("moveSelectedEntityForward"),
          object: nil
      )

      NotificationCenter.default.addObserver(
          self,
          selector: #selector(handleMoveEntityBackward),
          name: NSNotification.Name("moveSelectedEntityBackward"),
          object: nil
      )

      NotificationCenter.default.addObserver(
          self,
          selector: #selector(handleRotateEntityYLeft),
          name: NSNotification.Name("rotateSelectedEntityYLeft"),
          object: nil
      )

      NotificationCenter.default.addObserver(
          self,
          selector: #selector(handleRotateEntityYRight),
          name: NSNotification.Name("rotateSelectedEntityYRight"),
          object: nil
      )

      NotificationCenter.default.addObserver(
          self,
          selector: #selector(handleRotateEntityXLeft),
          name: NSNotification.Name("rotateSelectedEntityXLeft"),
          object: nil
      )

      NotificationCenter.default.addObserver(
          self,
          selector: #selector(handleRotateEntityXRight),
          name: NSNotification.Name("rotateSelectedEntityXRight"),
          object: nil
      )

      NotificationCenter.default.addObserver(
          self,
          selector: #selector(handleRotateEntityZLeft),
          name: NSNotification.Name("rotateSelectedEntityZLeft"),
          object: nil
      )

      NotificationCenter.default.addObserver(
          self,
          selector: #selector(handleRotateEntityZRight),
          name: NSNotification.Name("rotateSelectedEntityZRight"),
          object: nil
      )

      NotificationCenter.default.addObserver(
          self,
          selector: #selector(handleInvokeAnimation),
          name: NSNotification.Name("invokeEntityAnimation"),
          object: nil
      )

      NotificationCenter.default.addObserver(
          self,
          selector: #selector(handleRemoveSelectedEntity),
          name: NSNotification.Name("removeSelectedEntity"),
          object: nil
      )
      
      NotificationCenter.default.addObserver(
          self,
          selector: #selector(handleTransparencyUpdate(_:)),
          name: NSNotification.Name("updatePlaneTransparency"),
          object: nil
      )
    }

    deinit {
        NotificationCenter.default.removeObserver(self)
    }

    private static func createMarkerModel(anchorType: GeospatialManager.AnchorType) -> ModelEntity?
    {
      do {
        let entity = try Entity.loadModel(named: Constants.geospatialMarkerName)//method to load your anchor.
        var material = UnlitMaterial()
          
        material.color.texture = MaterialParameters.Texture(
          try .load(named: Constants.textureName(anchorType: anchorType)))
        entity.model?.materials = [material]
        entity.generateCollisionShapes(recursive: true)
        entity.isEnabled = true
        return entity
      } catch {
        return nil
      }
    }
//function to create a 3d model anchor and return it.
        

        //----new func for making your own 3d model
     private static func createCustomModel(modelName: String) -> ModelEntity?{
            do {
                let entity = try? Entity.loadModel(named: modelName)//method to load your anchor.
                entity?.generateCollisionShapes(recursive: true)
                entity?.isEnabled = true
                entity?.name = modelName
                return entity
            } catch {
                return nil
            }
        }
        private static func CreatePolygonEntity(Shape: String, mType: String, manager: GeospatialManager) -> ModelEntity? {
            do {
                // Create model entity with appropriate mesh and materials
                let modelEntity = ModelEntity(mesh: generateMesh(Shape: Shape, mType: mType))
                modelEntity.model?.materials = [generateMaterial(mType: mType, manager: manager)]  // Pass manager here
                modelEntity.generateCollisionShapes(recursive: true)
                
                // Adjust orientation for videos based on resolution
                if mType.lowercased() == "video" {
                    if let resolution = resolution {
                        if resolution.b != 0 {
                            modelEntity.orientation = simd_quatf(angle: -1.5708, axis: [0,0,1])
                        } else if resolution.a != 1.0 {
                            modelEntity.orientation = simd_quatf(angle: 1.5708 * 2, axis: [0,0,1])
                        }
                    }
                }
                
                // Position model so its bottom is at origin
                modelEntity.position.y = (modelEntity.model?.mesh.bounds.extents.y)! / 2
                modelEntity.name = Shape
                return modelEntity
            } catch {
                print("Error creating polygon entity: \(error)")
                return nil
            }
        }
        private static func generateMesh(Shape: String, mType: String) -> MeshResource {
            var mesh: MeshResource
            
            switch Shape.lowercased() {
            case "cube":
                switch mType.lowercased() {
                case "image":
                    let size = getBoxSizeForImage()
                    mesh = .generateBox(size: [size.0, size.1, size.1])
                case "video":
                    let size = getBoxSizeForVideo()
                    let z = min(size.0, size.1)
                    mesh = .generateBox(size: [size.0, size.1, z])
                default:
                    mesh = .generateBox(size: 0.05)
                }
            case "sphere":
                mesh = .generateSphere(radius: 0.025)
            case "plane":
                switch mType.lowercased() {
                case "image":
                    let size = getBoxSizeForImage()
                    mesh = .generatePlane(width: size.0, depth: size.1)
                case "video":
                    let size = getBoxSizeForVideo()
                    mesh = .generatePlane(width: size.0, depth: size.1)
                default:
                    mesh = .generatePlane(width: 0.1, depth: 0.1)
                }
            case "monitor":
                // Create a monitor with a screen and stand
                let boxSize: SIMD3<Float> = [0.1, 0.07, 0.01]
                mesh = .generateBox(size: boxSize)
            default:
                mesh = .generateBox(size: 0.05)
            }
            
            return mesh
        }

        private static func generateMaterial(mType: String, manager: GeospatialManager) -> RealityKit.Material {
            var material: RealityKit.Material
            
            switch mType.lowercased() {
            case "simple":
                material = SimpleMaterial(color: defaultColor, isMetallic: true)
            case "unlit":
                material = UnlitMaterial(color: defaultColor)
            case "image":
                // Try to load an image as a texture
                material = SimpleMaterial(
                    color: defaultColor, isMetallic: false
                )
                let imageURL = manager.uploadImageURL
                if let imageURL = imageURL {
                    if let texture = try? TextureResource.load(contentsOf: imageURL) {
                        var unlitMateril = SimpleMaterial()
                        unlitMateril.baseColor = MaterialColorParameter.texture(texture)
                        material = unlitMateril
                    }
                }
            case "video":
                if let videoURL = manager.uploadVideoURL {
                            let asset = AVURLAsset(url: videoURL)
                            let playerItem = AVPlayerItem(asset: asset)
                            
                            // Create an AVQueuePlayer instead of AVPlayer for looping support
                            let queuePlayer = AVQueuePlayer(playerItem: playerItem)
                            
                            // Create a looper immediately
                            let looper = AVPlayerLooper(player: queuePlayer, templateItem: playerItem)
                            
                            // Store the looper in a global array to prevent deallocation
                            VideoLooperRegistry.shared.register(looper: looper, forURL: videoURL)
                            
                            material = VideoMaterial(avPlayer: queuePlayer)
                            
                            // Set up video properties
                            resolution = resolutionForVideo(url: videoURL).1
                            
                            // Start playing
                            queuePlayer.play()
                        } else {
                            material = SimpleMaterial(color: .darkGray, isMetallic: false)
                        }
            default:
                material = SimpleMaterial(color: defaultColor, isMetallic: true)
            }
            
            return material
        }
        
        private static func getBoxSizeForImage() -> (Float, Float) {
            // If you have an image, calculate aspect ratio
            // For now, return a default size
            return (0.05, 0.05)
        }

        private static func getBoxSizeForVideo() -> (Float, Float) {
            guard let resolution = resolution else { return (0.05, 0.05) }
            
            // Use the resolution transform to determine video orientation
            if resolution.b != 0 {
                // Portrait video
                return (0.05, 0.09)
            } else {
                // Landscape video
                return (0.09, 0.05)
            }
        }

        private static func resolutionForVideo(url: URL) -> (CGSize?, CGAffineTransform?) {
            guard let track = AVURLAsset(url: url).tracks(withMediaType: AVMediaType.video).first else {
                return (nil, nil)
            }
            
            let size = track.naturalSize.applying(track.preferredTransform)
            return (CGSize(width: abs(size.width), height: abs(size.height)), track.preferredTransform)
        }
        
        //----
        private func removeAllEntity() {
            for (_, model) in anchorModels {
                model.removeFromParent()
            }
            
            anchorModels.removeAll()
            
            selectedEntity = nil
            selectedAnchorId = nil
        }
        
        private func removeSelectedEntity() {
            guard let entity = selectedEntity, let uuid = selectedAnchorId else {
                manager.selectedAnchorIdStatus = "No entity selected to remove"
                return
            }
 
            entity.removeFromParent()// Remove the entity from the scene

            anchorModels.removeValue(forKey: uuid)// Remove it from our dictionary of anchor models
            
            originalScales.removeValue(forKey: uuid)// Clear any stored transformation records
            originalPositions.removeValue(forKey: uuid)
            originalRotations.removeValue(forKey: uuid)
            
            NotificationCenter.default.post(name: NSNotification.Name("entityRemoved"), object: uuid)
            manager.selectedAnchorIdStatus = "Entity removed: \(uuid)"// Update status
            
           
            selectedEntity = nil // Clear selection state
            selectedAnchorId = nil
        }
        
        @objc func handleRemoveAllEntities(_ notification: Notification) {
            removeAllEntity()
            manager.selectedAnchorIdStatus = "All entities removed"
        }
        
        @objc func handleRemoveSelectedEntity(_ notification: Notification) {
            removeSelectedEntity()
        }
        @objc func handleRequestEntityTransform(_ notification: Notification) {
            if let requestedUUID = notification.object as? UUID,
               let entity = anchorModels[requestedUUID] {
                
                // Get the current transform
                let transform = entity.transform
                
                // Send response with transform
                NotificationCenter.default.post(
                    name: NSNotification.Name("entityTransformResponse"),
                    object: nil,
                    userInfo: [
                        "uuid": requestedUUID,
                        "transform": transform
                    ]
                )
            }
        }
        @objc func handleRequestModelInfo(_ notification: Notification) {
            if let uuid = notification.object as? UUID {
                let entity = anchorModels[uuid]
                
                var modelName = "Maxwell_The_cat"
                var materialIndex = 0
                
                if let entity = entity, !entity.name.isEmpty {
                    modelName = entity.name
                    print("📘 Using entity name as model: \(modelName)")
                } else if let storedModelName = entityModelNames[uuid] {
                    modelName = storedModelName
                }
                
                if let storedMaterialIndex = entityMaterialIndices[uuid] {
                    materialIndex = storedMaterialIndex
                }
                NotificationCenter.default.post(
                    name: NSNotification.Name("modelInfoResponse"),
                    object: nil,
                    userInfo: [
                        "uuid": uuid,
                        "modelName": modelName,
                        "materialIndex": materialIndex
                    ]
                )
            }
        }
        
@objc func handleTap(sender: UITapGestureRecognizer) {
    let location = sender.location(in: manager.arView)
    manager.selectedAnchorIdStatus = "Tap detected at \(location.x), \(location.y)"
    
    selectedEntity = nil
    selectedAnchorId = nil

    var entityFound = false    // Try to find if any entity is tapped
    
    for (uuid, model) in anchorModels {
        if let screenPosition = manager.arView.project(model.position(relativeTo: nil)) {
            let distance = sqrt(pow(screenPosition.x - location.x, 2) + pow(screenPosition.y - location.y, 2))
            if distance < 40 { // Reduced from 50 to make selection more precise
                selectedEntity = model
                selectedAnchorId = uuid
                entityFound = true
                break
            }
        }
    }// Method 1: Check if tap location is near any of our models in screen space

    if !entityFound {
        if let entity = manager.arView.entity(at: location) as? ModelEntity, 
           !streetscapeGeometryModels.values.contains(entity) {
            // Find the UUID for this entity
            for (uuid, model) in anchorModels where model == entity {
                selectedEntity = entity
                selectedAnchorId = uuid
                entityFound = true
                break
            }
        }
    }// Method 2: Try direct hit-testing if method 1 didn't find anything
    
    if let entity = selectedEntity, let uuid = selectedAnchorId {
        manager.selectedAnchorIdStatus = "Selected: \(uuid)"
        
        // Ensure the entity has collision for future direct hit-testing
        if entity.collision == nil {
            entity.collision = CollisionComponent(shapes: [ShapeResource.generateBox(size: entity.visualBounds(relativeTo: nil).extents)])
            entity.isEnabled = true
        }
        if let originalMaterials = entity.model?.materials {
            let highlightMaterial = UnlitMaterial(color: .yellow)
            entity.model?.materials = [highlightMaterial]
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                entity.model?.materials = originalMaterials
            }
        }
        let originalScale = entity.transform.scale
        entity.transform.scale *= 1.2
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            entity.transform.scale = originalScale
        }
    } else {
                let selectedModelName = manager.selectedModel
                let selectedMaterialType = manager.material[manager.selectedMaterialIndex]
                
                manager.selectedAnchorIdStatus = "Creating: \(selectedModelName) with material \(selectedMaterialType)"
                
                // Pass the selection info to the manager
                manager.createEntityAtTapLocation(location, modelName: selectedModelName, materialType: selectedMaterialType)
                
                // Add debug output
                print("Creating model: \(selectedModelName) with material: \(selectedMaterialType)")
    }
}

   @objc func handlePinch(_ gesture: UITapGestureRecognizer){}
   @objc func handleDrag(_ gesture: UITapGestureRecognizer){}

        // Add these methods to your Coordinator class:
        func enlargeSelectedEntity() {
            guard let entity = selectedEntity, let uuid = selectedAnchorId else {
                manager.selectedAnchorIdStatus = "No entity selected"
                return
            }
            
            // Store original scale if first time
            if originalScales[uuid] == nil {
                originalScales[uuid] = entity.transform.scale
            }
            
            // Enlarge by 20%
            entity.transform.scale *= 1.2
            scaleModificationCount += 1
            
            manager.selectedAnchorIdStatus = "Entity enlarged"
        }

        func shrinkSelectedEntity() {
            guard let entity = selectedEntity, let uuid = selectedAnchorId else {
                manager.selectedAnchorIdStatus = "No entity selected"
                return
            }
            
            // Store original scale if first time
            if originalScales[uuid] == nil {
                originalScales[uuid] = entity.transform.scale
            }
            
            // Shrink by 20%
            entity.transform.scale *= 0.8
            scaleModificationCount -= 1
            
            manager.selectedAnchorIdStatus = "Entity shrunk"
        }

        func moveSelectedEntityUp() {
            guard let entity = selectedEntity, let uuid = selectedAnchorId else {
                manager.selectedAnchorIdStatus = "No entity selected"
                return
            }
            
            if originalPositions[uuid] == nil {
                originalPositions[uuid] = entity.transform.translation
            }
            
            // Store current transform components
            let currentScale = entity.transform.scale
            let currentRotation = entity.transform.rotation
            
            // Only modify the translation
            entity.transform.translation.y += 0.3
            
            // Ensure scale and rotation remain the same
            entity.transform.scale = currentScale
            entity.transform.rotation = currentRotation
            
            manager.selectedAnchorIdStatus = "Entity moved up"
        }
        
        func moveSelectedEntityRight() {
            guard let entity = selectedEntity, let uuid = selectedAnchorId else {
                manager.selectedAnchorIdStatus = "No entity selected"
                return
            }
            
            if originalPositions[uuid] == nil {
                originalPositions[uuid] = entity.transform.translation
            }
            
            // Store current transform components
            let currentScale = entity.transform.scale
            let currentRotation = entity.transform.rotation
            
            // Only modify the translation
            entity.transform.translation.x += 0.3
            
            // Ensure scale and rotation remain the same
            entity.transform.scale = currentScale
            entity.transform.rotation = currentRotation
            
            manager.selectedAnchorIdStatus = "Entity moved up"
        }
        
        func moveSelectedEntityLeft() {
            guard let entity = selectedEntity, let uuid = selectedAnchorId else {
                manager.selectedAnchorIdStatus = "No entity selected"
                return
            }
            
            if originalPositions[uuid] == nil {
                originalPositions[uuid] = entity.transform.translation
            }
            
            // Store current transform components
            let currentScale = entity.transform.scale
            let currentRotation = entity.transform.rotation
            
            // Only modify the translation
            entity.transform.translation.x -= 0.3
            
            // Ensure scale and rotation remain the same
            entity.transform.scale = currentScale
            entity.transform.rotation = currentRotation
            
            manager.selectedAnchorIdStatus = "Entity moved up"
        }
        
        func moveSelectedEntityBackward() {
            guard let entity = selectedEntity, let uuid = selectedAnchorId else {
                manager.selectedAnchorIdStatus = "No entity selected"
                return
            }
            
            if originalPositions[uuid] == nil {
                originalPositions[uuid] = entity.transform.translation
            }
            
            // Store current transform components
            let currentScale = entity.transform.scale
            let currentRotation = entity.transform.rotation
            
            // Only modify the translation
            entity.transform.translation.z -= 0.3
            
            // Ensure scale and rotation remain the same
            entity.transform.scale = currentScale
            entity.transform.rotation = currentRotation
            
            manager.selectedAnchorIdStatus = "Entity moved up"
        }
        func moveSelectedEntityForward() {
            guard let entity = selectedEntity, let uuid = selectedAnchorId else {
                manager.selectedAnchorIdStatus = "No entity selected"
                return
            }
            
            if originalPositions[uuid] == nil {
                originalPositions[uuid] = entity.transform.translation
            }
            
            // Store current transform components
            let currentScale = entity.transform.scale
            let currentRotation = entity.transform.rotation
            
            // Only modify the translation
            entity.transform.translation.z += 0.3
            
            // Ensure scale and rotation remain the same
            entity.transform.scale = currentScale
            entity.transform.rotation = currentRotation
            
            manager.selectedAnchorIdStatus = "Entity moved up"
        }

        func moveSelectedEntityDown() {
            guard let entity = selectedEntity, let uuid = selectedAnchorId else { return }
            
            if originalPositions[uuid] == nil {
                originalPositions[uuid] = entity.transform.translation
            }
            
            // Store current transform components
            let currentScale = entity.transform.scale
            let currentRotation = entity.transform.rotation
            
            // Only modify the translation
            entity.transform.translation.y -= 0.3
            
            // Ensure scale and rotation remain the same
            entity.transform.scale = currentScale
            entity.transform.rotation = currentRotation
            
            manager.selectedAnchorIdStatus = "Entity moved down"
        }
        
        func getSelectedEntityInfo() {
            guard let entity = selectedEntity, let uuid = selectedAnchorId else { return }
            
            if originalPositions[uuid] == nil {
                originalPositions[uuid] = entity.transform.translation
            }
        }

        func resetSelectedEntityTransformations() {
            guard let entity = selectedEntity, let uuid = selectedAnchorId else { return }
            
            if let originalScale = originalScales[uuid] {
                entity.transform.scale = originalScale
                originalScales.removeValue(forKey: uuid)
            }
            
            if let originalPosition = originalPositions[uuid] {
                entity.transform.translation = originalPosition
                originalPositions.removeValue(forKey: uuid)
            }
            
            if let originalRotation = originalRotations[uuid] {
                entity.transform.rotation = originalRotation
                originalRotations.removeValue(forKey: uuid)
            }
            
            scaleModificationCount = 0
            manager.selectedAnchorIdStatus = "Entity reset"
        }

        @objc func handleEnlargeEntity(_ notification: Notification) {
            enlargeSelectedEntity()
        }

        @objc func handleShrinkEntity(_ notification: Notification) {
            shrinkSelectedEntity()
        }

        @objc func handleMoveEntityUp(_ notification: Notification) {
            moveSelectedEntityUp()
        }

        @objc func handleMoveEntityDown(_ notification: Notification) {
            moveSelectedEntityDown()
        }

        @objc func handleResetEntityTransformations(_ notification: Notification) {
            resetSelectedEntityTransformations()
        }

        @objc func handleMoveEntityRight(_ notification: Notification) {
            moveSelectedEntityRight()
        }

        @objc func handleMoveEntityLeft(_ notification: Notification) {
            moveSelectedEntityLeft()
        }

        @objc func handleMoveEntityForward(_ notification: Notification) {
            moveSelectedEntityForward()
        }

        @objc func handleMoveEntityBackward(_ notification: Notification) {
            moveSelectedEntityBackward()
        }

        @objc func handleRotateEntityYLeft(_ notification: Notification) {
            rotateSelectedEntityYLeft()
        }

        @objc func handleRotateEntityYRight(_ notification: Notification) {
            rotateSelectedEntityYRight()
        }

        @objc func handleRotateEntityXLeft(_ notification: Notification) {
            rotateSelectedEntityXLeft()
        }

        @objc func handleRotateEntityXRight(_ notification: Notification) {
            rotateSelectedEntityXRight()
        }

        @objc func handleRotateEntityZLeft(_ notification: Notification) {
            rotateSelectedEntityZLeft()
        }

        @objc func handleRotateEntityZRight(_ notification: Notification) {
            rotateSelectedEntityZRight()
        }
        
        @objc func handleInvokeAnimation(_ notification: Notification) {
            invokeEntityAnimation()
        }
        
        @objc func handleModelSelection(_ notification: Notification) {
            if let userInfo = notification.userInfo {
                nextModelName = userInfo["modelName"] as? String
                nextMaterialType = userInfo["materialType"] as? String ?? "Default"
                
                // Extract transform data if available
                if let transformData = userInfo["entityTransform"] as? EntityTransform {
                    nextEntityTransform = transformData
                }
                
                // Store the entity UUID if provided (for restoring)
                if let entityUUIDString = userInfo["entityUUID"] as? String,
                   let uuid = UUID(uuidString: entityUUIDString) {
                    nextEntityUUID = uuid
                }
            }
        }
        
        func rotateSelectedEntityYLeft() {
            guard let entity = selectedEntity, let uuid = selectedAnchorId else { return }
            
            if originalRotations[uuid] == nil {
                originalRotations[uuid] = entity.transform.rotation
            }
            let currentScale = entity.transform.scale
            let currentPosition = entity.transform.translation
            
           
            let rotation = simd_quatf(angle: -.pi/6, axis: SIMD3<Float>(0, 1, 0))
            entity.transform.rotation = simd_mul(entity.transform.rotation, rotation)

            entity.transform.scale = currentScale
            entity.transform.translation = currentPosition
            
            manager.selectedAnchorIdStatus = "Entity rotated left"
        } // Rotate counter-clockwise

        func rotateSelectedEntityYRight() {
            guard let entity = selectedEntity, let uuid = selectedAnchorId else { return }
            
            if originalRotations[uuid] == nil {
                originalRotations[uuid] = entity.transform.rotation
            }

            let currentScale = entity.transform.scale
            let currentPosition = entity.transform.translation

            let rotation = simd_quatf(angle: .pi/6, axis: SIMD3<Float>(0, 1, 0))
            entity.transform.rotation = simd_mul(entity.transform.rotation, rotation)
            
            entity.transform.scale = currentScale
            entity.transform.translation = currentPosition
            
            manager.selectedAnchorIdStatus = "Entity rotated right"
        }// Rotate clockwise

        func rotateSelectedEntityXLeft() {
            guard let entity = selectedEntity, let uuid = selectedAnchorId else { return }
            
            if originalRotations[uuid] == nil {
                originalRotations[uuid] = entity.transform.rotation
            }

            let currentScale = entity.transform.scale
            let currentPosition = entity.transform.translation
            
            
            let rotation = simd_quatf(angle: -.pi/6, axis: SIMD3<Float>(1, 0, 0))
            entity.transform.rotation = simd_mul(entity.transform.rotation, rotation)

            entity.transform.scale = currentScale
            entity.transform.translation = currentPosition
            
            manager.selectedAnchorIdStatus = "Entity tilted forward"
        }// Rotate around X axis (pitch/tilt forward)

        func rotateSelectedEntityXRight() {
            guard let entity = selectedEntity, let uuid = selectedAnchorId else { return }
            
            if originalRotations[uuid] == nil {
                originalRotations[uuid] = entity.transform.rotation
            }

            let currentScale = entity.transform.scale
            let currentPosition = entity.transform.translation

            let rotation = simd_quatf(angle: .pi/6, axis: SIMD3<Float>(1, 0, 0))
            entity.transform.rotation = simd_mul(entity.transform.rotation, rotation)

            entity.transform.scale = currentScale
            entity.transform.translation = currentPosition
            
            manager.selectedAnchorIdStatus = "Entity tilted backward"
        }// Rotate around X axis (pitch/tilt backward)

        func rotateSelectedEntityZLeft() {
            guard let entity = selectedEntity, let uuid = selectedAnchorId else { return }
            
            if originalRotations[uuid] == nil {
                originalRotations[uuid] = entity.transform.rotation
            }

            let currentScale = entity.transform.scale
            let currentPosition = entity.transform.translation
            
            let rotation = simd_quatf(angle: -.pi/6, axis: SIMD3<Float>(0, 0, 1))
            entity.transform.rotation = simd_mul(entity.transform.rotation, rotation)

            entity.transform.scale = currentScale
            entity.transform.translation = currentPosition
            
            manager.selectedAnchorIdStatus = "Entity rolled counter-clockwise"
        }// Rotate around Z axis (roll counter-clockwise)

        func rotateSelectedEntityZRight() {
            guard let entity = selectedEntity, let uuid = selectedAnchorId else { return }
            
            if originalRotations[uuid] == nil {
                originalRotations[uuid] = entity.transform.rotation
            }

            let currentScale = entity.transform.scale
            let currentPosition = entity.transform.translation
            
            let rotation = simd_quatf(angle: .pi/6, axis: SIMD3<Float>(0, 0, 1))
            entity.transform.rotation = simd_mul(entity.transform.rotation, rotation)

            entity.transform.scale = currentScale
            entity.transform.translation = currentPosition
            
            manager.selectedAnchorIdStatus = "Entity rolled clockwise"
        }// Rotate around Z axis (roll clockwise)
        
        func invokeEntityAnimation() {
            guard let entity = selectedEntity, let uuid = selectedAnchorId else {
                manager.selectedAnchorIdStatus = "No entity selected for animation"
                return
            }
            var isVideoMaterial = false
                if let model = entity.model {
                    let materials = model.materials
                    for material in materials {
                        if let videoMaterial = material as? VideoMaterial,
                           let avPlayer = videoMaterial.avPlayer {
                            isVideoMaterial = true
                            
                            // Toggle video playback
                            if avPlayer.timeControlStatus == .playing {
                                // If playing, pause it
                                avPlayer.pause()
                                manager.selectedAnchorIdStatus = "Video paused"
                            } else {
                                // If it's a regular AVPlayer (not queue player), we need manual looping
                                if let regularPlayer = avPlayer as? AVPlayer,
                                   !(avPlayer is AVQueuePlayer),
                                   let currentItem = regularPlayer.currentItem {
                                    // Set up notification to restart when playback ends
                                    NotificationCenter.default.removeObserver(self,
                                                                              name: .AVPlayerItemDidPlayToEndTime,
                                                                              object: currentItem)
                                    
                                    NotificationCenter.default.addObserver(forName: .AVPlayerItemDidPlayToEndTime,
                                                                          object: currentItem,
                                                                          queue: .main) { _ in
                                        regularPlayer.seek(to: CMTime.zero)
                                        regularPlayer.play()
                                    }
                                }
                                
                                // Start playing (works for both AVPlayer and AVQueuePlayer)
                                avPlayer.play()
                                manager.selectedAnchorIdStatus = "Video playing"
                            }
                            break
                        }
                    }
                }
            if !isVideoMaterial {
                if entity.availableAnimations.isEmpty {
                    manager.selectedAnchorIdStatus = "Entity has no available animations"
                    return
                }
                
                if animatingEntities.contains(uuid) {
                    // If it's currently animating, stop it
                    entity.stopAllAnimations()
                    animatingEntities.remove(uuid)
                    manager.selectedAnchorIdStatus = "Animation stopped"
                } else {
                    // If it's not animating, start animation
                    for animation in entity.availableAnimations {
                        if #available(iOS 15.0, *) {
                            entity.playAnimation(animation.repeat())
                        } else {
                            entity.playAnimation(animation)
                        }
                    }
                    animatingEntities.insert(uuid)
                    manager.selectedAnchorIdStatus = "Animation playing"
                }
            }
        }

    private static func createStreetscapeGeometryModel(_ geometry: GARStreetscapeGeometry, transparent: Bool, invisible: Bool = false)
      -> ModelEntity?
    {
      var descriptor = MeshDescriptor()

      var vertices: [simd_float3] = []
      for i in 0..<Int(geometry.mesh.vertexCount) {
        let vertex = geometry.mesh.vertices[i]
        vertices.append(simd_make_float3(vertex.x, vertex.y, vertex.z))
      }
      descriptor.positions = MeshBuffers.Positions(vertices)

      var triangleIndices: [UInt32] = []
      for i in 0..<Int(geometry.mesh.triangleCount) {
        let triangle = geometry.mesh.triangles[i]
        triangleIndices.append(triangle.indices.0)
        triangleIndices.append(triangle.indices.1)
        triangleIndices.append(triangle.indices.2)
      }
      descriptor.primitives = .triangles(triangleIndices)

      guard let mesh = try? MeshResource.generate(from: [descriptor]) else { return nil }
      
      // Use appropriate material based on visibility mode
      let material: RealityKit.Material
      if geometry.type == .terrain {
        if invisible {
          material = Constants.invisibleTerrainMaterial
        } else if transparent {
          material = Constants.transparentTerrainMaterial
        } else {
          material = Constants.terrainMaterial
        }
      } else {
        material = Constants.randomBuildingMaterial(transparent: transparent, invisible: invisible)
      }
      
      let model = ModelEntity(mesh: mesh, materials: [material])

      // Need the iOS 18 SDK for `triangleFillMode`.
      #if __IPHONE_18_0
        if #available(iOS 18, *) {
          let linesMaterial = UnlitMaterial(color: transparent ? UIColor.black.withAlphaComponent(0.3) : .black)
          linesMaterial.triangleFillMode = .lines
          model.addChild(ModelEntity(mesh: mesh, materials: [linesMaterial]))
        }
      #endif

      return model
    }//this method shows the location structure, change into transparent later
        
    private static func createPlaneMesh(planeAnchor: ARPlaneAnchor) -> MeshResource? {
      var descriptor = MeshDescriptor()
      descriptor.positions = MeshBuffers.Positions(planeAnchor.geometry.vertices)
      descriptor.primitives = .triangles(planeAnchor.geometry.triangleIndices.map { UInt32($0) })
      return try? MeshResource.generate(from: [descriptor])
    }

    private static func createPlaneModel(planeAnchor: ARPlaneAnchor, transparent: Bool = false, invisible: Bool = false) -> ModelEntity? {
      guard let mesh = createPlaneMesh(planeAnchor: planeAnchor) else { return nil }
      let material = invisible ? Constants.invisiblePlaneMaterial :
                    (transparent ? Constants.transparentplaneMaterial : Constants.planeMaterial)
      return ModelEntity(mesh: mesh, materials: [material])
    }

    private static func updatePlaneModel(model: ModelEntity, planeAnchor: ARPlaneAnchor, transparent: Bool = false, invisible: Bool = false) {
      guard let mesh = createPlaneMesh(planeAnchor: planeAnchor) else { return }
      model.model?.mesh = mesh
      // Update material based on transparency setting
      if let modelComponent = model.components[ModelComponent.self] as? ModelComponent {
        let material = invisible ? Constants.invisiblePlaneMaterial :
                      (transparent ? Constants.transparentplaneMaterial : Constants.planeMaterial)
        model.model?.materials = [material]
      }
    }

    func session(_ session: ARSession, didAdd anchors: [ARAnchor]) {
      for anchor in anchors {
        guard let planeAnchor = (anchor as? ARPlaneAnchor) else { continue }
        guard let model = Coordinator.createPlaneModel(planeAnchor: planeAnchor, transparent: manager.transparentGeometryEnabled, invisible: manager.invisibleGeometryEnabled) else { continue }
        planeModels[anchor.identifier] = model
        let anchorEntity = AnchorEntity(.anchor(identifier: anchor.identifier))
        anchorEntity.addChild(model)
        manager.arView.scene.addAnchor(anchorEntity)
      }
    }

    func session(_ session: ARSession, didUpdate anchors: [ARAnchor]) {
      for anchor in anchors {
        guard let planeAnchor = (anchor as? ARPlaneAnchor) else { continue }
        guard let model = planeModels[planeAnchor.identifier] else { continue }
        Coordinator.updatePlaneModel(model: model, planeAnchor: planeAnchor, transparent: manager.transparentGeometryEnabled, invisible: manager.invisibleGeometryEnabled)
      }
    }

    func session(_ session: ARSession, didRemove anchors: [ARAnchor]) {
      for anchor in anchors {
        guard anchor is ARPlaneAnchor else { continue }
        let model = planeModels.removeValue(forKey: anchor.identifier)
        model?.parent?.removeFromParent()
      }
    }

      func session(_ session: ARSession, didUpdate frame: ARFrame) {
          guard let garFrame = manager.update(frame) else { return }
          
          // Hide all anchors and geometries if not localized to high accuracy.
          worldOrigin.isEnabled = manager.earthTracking && manager.highAccuracy
          
          var currentAnchorIds = Set<UUID>()
          
          for garAnchor in garFrame.anchors {
              currentAnchorIds.insert(garAnchor.identifier)
              
              var model = anchorModels[garAnchor.identifier]
              if model == nil {
                          guard let anchorType = manager.anchorTypes[garAnchor.identifier] else { continue }
                          let modelName: String
                          let materialType: String
                          
                  if let nextName = nextModelName {
                                  modelName = nextName
                                  materialType = nextMaterialType

                                  nextModelName = nil
                                  nextMaterialType = "Default"
                              } else {
                                  modelName = manager.selectedModel
                                  materialType = manager.material[manager.selectedMaterialIndex]
                              }
                          
                          if ["cube", "sphere", "plane", "monitor"].contains(modelName.lowercased()) {
                              model = Coordinator.CreatePolygonEntity(Shape: modelName, mType: materialType, manager: self.manager)
                              manager.selectedAnchorIdStatus = "▶️ Created polygon: \(modelName)"
                          } else {
                              model = Coordinator.createCustomModel(modelName: modelName)
                              manager.selectedAnchorIdStatus = "▶️ Created custom model: \(modelName)"
                          }
                  
                            model?.name = modelName
                            entityMaterialIndices[garAnchor.identifier] = manager.selectedMaterialIndex
                  
                          anchorModels[garAnchor.identifier] = model
                          if let modelEntity = model {
                            // Combine anchor's world transform and saved local transform
                            let local = nextEntityTransform.map { t in
                                Transform(scale: t.scale, rotation: t.rotation, translation: t.position)
                            } ?? Transform()
                            let worldM = garAnchor.transform
                            let finalM = simd_mul(worldM, local.matrix)
                            // Create a static AnchorEntity at the combined transform
                            let anchorEntity = AnchorEntity(world: finalM)
                            manager.arView.scene.addAnchor(anchorEntity)
                            anchorEntity.addChild(modelEntity)
                            modelEntity.generateCollisionShapes(recursive: true)
                            nextEntityTransform = nil
                          }
                          if let uuid = nextEntityUUID, model != nil {
                              // Store model with restored UUID instead of garAnchor's identifier
                              anchorModels[uuid] = model
                              
                              // Since entity.name is set to model name, we only need to track material index
                              entityMaterialIndices[uuid] = manager.selectedMaterialIndex
                              
                              // Remove the temporary reference
                              if uuid != garAnchor.identifier {
                                  anchorModels.removeValue(forKey: garAnchor.identifier)
                                  entityMaterialIndices.removeValue(forKey: garAnchor.identifier)
                              }
                              
                              nextEntityUUID = nil
                          }
                          
                          guard let model else { continue }
                          
                          // Continue with the default transform setup if no custom transform was applied
                          if nextEntityTransform == nil {
                              // No default transform applied
                          }
                      }
          }
          
          for anchorId in anchorModels.keys {
              if !currentAnchorIds.contains(anchorId) {
                  anchorModels[anchorId]?.removeFromParent()
              }
          }
          
          for (_, model) in planeModels {
              // Update plane transparency when the setting changes
              if let modelComponent = model.components[ModelComponent.self] as? ModelComponent {
                let material = manager.invisibleGeometryEnabled ? Constants.invisiblePlaneMaterial :
                              (manager.transparentGeometryEnabled ? Constants.transparentplaneMaterial : Constants.planeMaterial)
                model.model?.materials = [material]
              }
              // Hide planes when showing Streetscape Geometry.
              model.isEnabled = !manager.streetscapeGeometryEnabled
          }
          
          guard let geometries = garFrame.streetscapeGeometries else {
              for (_, model) in streetscapeGeometryModels {
                  model.removeFromParent()
              }
              streetscapeGeometryModels.removeAll()
              return
          }
          
          for geometry in geometries {
              var model = streetscapeGeometryModels[geometry.identifier]
              if model == nil {
                  model = Coordinator.createStreetscapeGeometryModel(
                    geometry, 
                    transparent: manager.transparentGeometryEnabled,
                    invisible: manager.invisibleGeometryEnabled
                  )
                  model?.name = geometry.type == .terrain ? "terrain" : "building"
                  streetscapeGeometryModels[geometry.identifier] = model
                  model?.setParent(worldOrigin)
              } else if manager.transparentGeometryEnabled != wasLastTransparentMode ||
                       manager.invisibleGeometryEnabled != wasLastInvisibleMode {
                  // Only recreate if visibility modes changed
                  if let existing = model {
                      existing.removeFromParent()
                  }
                  model = Coordinator.createStreetscapeGeometryModel(
                    geometry, 
                    transparent: manager.transparentGeometryEnabled,
                    invisible: manager.invisibleGeometryEnabled
                  )
                  model?.name = geometry.type == .terrain ? "terrain" : "building"
                  streetscapeGeometryModels[geometry.identifier] = model
                  model?.setParent(worldOrigin)
              }
              guard let model else { continue }
              
              model.transform = Transform(matrix: geometry.meshTransform)
              
              if geometry.trackingState == .stopped {
                  // Remove geometries that permanently stopped tracking.
                  streetscapeGeometryModels.removeValue(forKey: geometry.identifier)
                  model.removeFromParent()
              } else {
                  // Hide geometries if not actively tracking.
                  model.isEnabled = (geometry.trackingState == .tracking)
              }
          }
          
          wasLastTransparentMode = manager.transparentGeometryEnabled
          wasLastInvisibleMode = manager.invisibleGeometryEnabled
      }
      
      @objc func handleTransparencyUpdate(_ notification: Notification) {
          let transparentMode: Bool
          let invisibleMode: Bool
          
          if let modes = notification.object as? [String: Bool] {
              transparentMode = modes["transparent"] ?? false
              invisibleMode = modes["invisible"] ?? false
          } else {
              // Legacy format
              transparentMode = notification.object as? Bool ?? false
              invisibleMode = false
          }
          
          // Update streetscape geometry materials
          for (_, model) in streetscapeGeometryModels {
              if let meshEntity = model.children.first(where: { $0 is ModelEntity }) as? ModelEntity {
                  // Handle wireframe outline separately to keep it visible
                  continue
              }
              
              // Update main geometry material
              if let modelComponent = model.components[ModelComponent.self] as? ModelComponent {
                  if model.name == "terrain" {
                      let material = invisibleMode ? Constants.invisibleTerrainMaterial :
                                    (transparentMode ? Constants.transparentTerrainMaterial : Constants.terrainMaterial)
                      model.model?.materials = [material]
                  } else {
                      model.model?.materials = [Constants.randomBuildingMaterial(transparent: transparentMode, invisible: invisibleMode)]
                  }
              }
          }
          
          // Update plane materials
          for (_, model) in planeModels {
              if let modelComponent = model.components[ModelComponent.self] as? ModelComponent {
                  let material = invisibleMode ? Constants.invisiblePlaneMaterial :
                                (transparentMode ? Constants.transparentplaneMaterial : Constants.planeMaterial)
                  model.model?.materials = [material]
              }
          }
      }
  }

  func makeUIView(context: Context) -> ARView {
    return manager.arView
  }

  func updateUIView(_ uiView: ARView, context: Context) {}

  func makeCoordinator() -> Coordinator {
    return Coordinator(manager)
  }
}

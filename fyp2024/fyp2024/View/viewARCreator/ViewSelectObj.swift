//
//  ViewSelectObj.swift
//  GeospatialExample
//
//  Created by Delta Lamda on 12/4/2025.
//

import SwiftUI
import SceneKit
import SceneKit.ModelIO
import Foundation

struct ViewSelectMaterial: View {
    let manager: GeospatialManager
    @Binding var material: [String]
    @Binding var selectedMaterialIndex: Int
    @Binding var showImagePicker: Bool
    @Binding var showMoviePicker: Bool
    var body: some View {
            if selectedMaterialIndex == 1 {
                HStack{
                    Text("Current Image")
                    Spacer()
                    Button{
                        //importVdo / img
                        showImagePicker.toggle()
                        
                    }label: {
                        Image(systemName: "document.badge.plus")
                            .foregroundColor(.black)
                            .font(.system(size: 24))
                            .padding(.top, 4)
                            .padding(.trailing, 8)
                    }
                }
                .padding(.horizontal)
            }
        if selectedMaterialIndex == 2 {
            HStack{
                Text("Current Video")
                Spacer()
                Button{
                    //importVdo / img
                    
                    showMoviePicker.toggle()
                }label: {
                    Image(systemName: "document.badge.plus")
                        .foregroundColor(.black)
                        .font(.system(size: 24))
                        .padding(.top, 4)
                        .padding(.trailing, 8)
                }
            }
            .padding(.horizontal)
        }
            HStack(){
                Text("Material")
                Spacer()
                Picker("Material", selection: $selectedMaterialIndex) {
                    ForEach(0..<material.count, id: \.self) { index in
                        Text(material[index])
                    }
                }
                .onChange(of: selectedMaterialIndex) { newIndex in
                                manager.selectedMaterialIndex = newIndex
                            }
            }
            .padding(.horizontal)
    }
}


struct ModelSelectionView: View {
    let manager: GeospatialManager
    @Binding var availableModels: [String]
    @Binding var selectedModel: String
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false ) {
            HStack(spacing: 15) {
                VStack {
                    Button{
                        //open file...
                    } label: {
                        //viewOperationBtn(image: "document.badge.plus", size: 35, description: "Add")
                        VStack {
                            RoundedRectangle(cornerRadius: 8)
                                .fill(Color.yellow.opacity(0.3))
                                .frame(width: 60, height: 60)
                                .overlay(
                                        //document.badge.plus
                                        Image(systemName: "document.badge.plus.fill")
                                            .foregroundColor(.black)
                                            .font(.system(size: 28))
                                            .padding(.top, 4)
                                )
                            Text("Add")
                                .font(.caption)
                                .foregroundStyle(Color.black)
                        }
                    }
                }
                ForEach(availableModels, id: \.self) { model in
                    VStack {
                        LoadModelImg(modelName: model)
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(selectedModel == model ? Color.blue : Color.clear, lineWidth: 2)
                            )
                            .onTapGesture {
                                selectedModel = model
                                manager.selectedModel = model
                            }
                        
                        Text(model)
                            .font(.caption)
                    }
                }
                
            }
            .padding()
        }
    }
}
class ARQLThumbnailGenerator {
    private let device = MTLCreateSystemDefaultDevice()!

    /// Create a thumbnail image of the asset with the specified URL at the specified
    /// animation time. Supports loading of .scn, .usd, .usdz, .obj, and .abc files,
    /// and other formats supported by ModelIO.
    /// - Parameters:
    ///     - url: The file URL of the asset.
    ///     - size: The size (in points) at which to render the asset.
    ///     - time: The animation time to which the asset should be advanced before snapshotting.
    func thumbnail(for url: URL, size: CGSize, time: TimeInterval = 0) -> UIImage? {
        let renderer = SCNRenderer(device: device, options: [:])
        
        // Enhanced lighting setup for better material display
        let scene: SCNScene

            // For other formats, use ModelIO with proper material loading
            let asset = MDLAsset(url: url)
            // Enable material loading
            asset.loadTextures()
            
            // Convert to SCNScene preserving materials
            scene = SCNScene(mdlAsset: asset)
        
        // Set scene to renderer with better environment
        renderer.scene = scene
        
        // Set environment map for better material rendering
        renderer.autoenablesDefaultLighting = true
        
        // Add camera for closer zoom
        let camera = SCNCamera()
        let cameraNode = SCNNode()
        cameraNode.camera = camera
        cameraNode.position = SCNVector3(x: 0, y: 25, z: 80)  // Closer z position (smaller value = closer)
        scene.rootNode.addChildNode(cameraNode)
        
        // Rotate model slightly for better view
        scene.rootNode.childNodes.forEach { node in
            if node.camera == nil && node.light == nil {
                node.eulerAngles = SCNVector3(x: 0.5, y: -6.5, z: 0)
            }
        }
        
        // Generate thumbnail with antialising for better quality
        let image = renderer.snapshot(atTime: time, with: size, antialiasingMode: .multisampling4X)
        return image
    }
}

struct ViewCreatorWrapper: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ZStack(alignment: .topLeading) {
            // Original ViewCreator view
            ViewCreator()
            
            // Back button
            Button(action: {
                dismiss() // This dismisses the modal and returns to home
            }) {
                HStack {
                    Image(systemName: "chevron.left")
                    Text("Back")
                }
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(.gray)
                .padding(.horizontal, 16)
                .padding(.vertical, 10)
                .background(
                    Capsule()
                        .fill(
//                            .white
                            LinearGradient(
                                gradient: Gradient(colors: [.colorLofiPink, .colorLofiBlue]),
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                )
                .shadow(color: Color.black.opacity(0.2), radius: 4, x: 0, y: 2)
            }
            .padding(.leading, 20)
            .padding(.top, 60) // Adjust based on safe area
        }
        .edgesIgnoringSafeArea(.all) // Make the content fill the entire screen
    }
}


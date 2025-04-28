//
//  ViewCreator.swift
//  GeospatialExample
//
//  Created by Delta Lamda on 5/4/2025.
//

import SwiftUI
import SceneKit
import Metal
import RealityKit

struct ViewCreator: View {

    //      @State private var showAlert = false
    @StateObject var manager = GeospatialManager()
    @State private var isExpandedLocationTrack = false
    @State private var showStatusBars = false
    @State private var showObjSelectionBars = false
    @State private var showDocumentPicker = false
    @State private var showSessionListView = false
    @State private var showSaveSessionDialog = false
    @State private var currentAnchorCount = 0
    @State var selected_lower_tab = 1 // Default to tab 1
    @State private var availableModels = ["cube", "sphere", "plane", "monitor", "bababooey_Cat", "Maxwell_The_cat"]
    @State private var material = ["Default", "Image", "Video"]
    @State private var showImagePicker: Bool = false
    @State private var showMoviePicker: Bool = false

    @State private var selectedMaterialIndex = 0 {
            didSet {
                // Sync with manager when changed
                manager.selectedMaterialIndex = selectedMaterialIndex
                manager.selectedAnchorIdStatus = "🔹 MATERIAL SELECTION CHANGED: \(material[selectedMaterialIndex])"
            }
        }
    @State private var selectedModel: String = "Maxwell_The_cat" {
            didSet {
                // Sync with manager when changed
                manager.selectedModel = selectedModel
                manager.selectedAnchorIdStatus = "🔸 MODEL SELECTION CHANGED: \(selectedModel)"
            }
        }

    private let screenH = UIScreen.main.bounds.size.height
    private let font = Font.system(size: 14)
    private let boldFont = Font.system(size: 14, weight: .bold)
    private let anchorTypes: [(GeospatialManager.AnchorType, String)] = [//thing within anchor setting
        (.geospatial, "Geospatial"),
        (.terrain, "Terrain"),
        (.rooftop, "Rooftop"),
    ]
    

    var body: some View {
        ZStack {
            ARViewCreator(manager: manager)
                .ignoresSafeArea()//the camera view
            
            VStack {
//                viewBtnLocationTrackLabel(info: manager.trackingLabel)
                if isExpandedLocationTrack {
                                ZStack(alignment: .leading) {
                                    RoundedRectangle(cornerRadius: 15)
                                        .fill(Color.white)
                                        .stroke(.blue, lineWidth: 1)
                                        .frame(height: 140)
                                        .opacity(0.9)
                                    Text(manager.trackingLabel)
                                        .foregroundStyle(.black)
                                        .lineLimit(6)
                                        .multilineTextAlignment(.leading)
                                        .padding(.leading)
                                }.padding()
                            }
                Spacer()
                
                if manager.tapScreenVisible {// seems means if the app can access tap from phone
                    Text("TAP ON SCREEN TO CREATE ANCHOR") //a words always show
                        .font(boldFont)
                        .foregroundStyle(.white)
                }
                
                if showStatusBars {
                    DynamicTextBox(
                        title: "Status Tracking : ",
                        content: manager.statusLabel
                    )
//                    DynamicTextBox(
//                        title: "Caution",
//                        content: manager.selectedAnchorIdStatus
//                    )
                }
                
                if showObjSelectionBars {
                    ZStack(alignment: .leading) {
                        RoundedRectangle(cornerRadius: 25)
                            .fill(Color.white)
                            .stroke(.blue, lineWidth: 1)
                            .opacity(0.9)
                        
                        VStack{
                            if selectedModel == "cube" || selectedModel == "plane" || selectedModel == "sphere" || selectedModel == "monitor"  {
                                ViewSelectMaterial( manager: manager, material: $material, selectedMaterialIndex: $selectedMaterialIndex, showImagePicker : $showImagePicker, showMoviePicker : $showMoviePicker)
                                    .padding(.top, 5)
                            }
                            
                            ModelSelectionView(manager: manager, availableModels: $availableModels, selectedModel: $selectedModel)
                        }
                    }
                    .padding(3)
                    .fixedSize(horizontal: false, vertical: true)
                }
                    
                    VStack{
                        // Scrollable row of buttons
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack {
                                // Dynamically show buttons based on the selected tab
                                if selected_lower_tab == 1 {
                                    viewBtnSetAnchor(manager: manager, showObjSelectionBars: $showObjSelectionBars )
                                    if manager.anchorModeVisible  {
                                        Menu {
                                            Text("Select Anchor Type")
                                                .font(.headline)
                                                .foregroundColor(.blue)
                                            Divider()
                                            
                                            Picker("Anchor Type", selection: $manager.anchorType) {
                                                ForEach(anchorTypes, id: \.self.0) { type in
                                                    Text(type.1).tag(type.0)
                                                }
                                            }
                                            .pickerStyle(InlinePickerStyle())
                                            .labelsHidden()
                                        } label: {
                                            viewOperationBtn(image : "gearshape", size :30, description: "Anchor Type")
                                            
                                        }
                                    }
                                } else if selected_lower_tab == 2 {
                                    viewBtnSetModify(manager: manager)
                                } else if selected_lower_tab == 3 {
                                    viewBtnSetRotation(manager: manager)
                                }else if selected_lower_tab == 4 {
                                    Menu {
//                                        Toggle(isOn: $manager.streetscapeGeometryEnabled) {
//                                            Text("SHOW GEOMETRY")
//                                                .font(boldFont)
//                                                .foregroundStyle(.white)
//                                                .frame(maxWidth: .infinity, alignment: .trailing)
//                                        }
                                        
                                        Toggle(isOn: $manager.transparentGeometryEnabled) {
                                            Text("TRANSPARENT MODE")
                                                .font(boldFont)
                                                .foregroundStyle(.white)
                                                .frame(maxWidth: .infinity, alignment: .trailing)
                                        }
                                        .onChange(of: manager.transparentGeometryEnabled) { _ in
                                            manager.toggleTransparentGeometry()
                                        }
                                        
                                        Toggle(isOn: $manager.invisibleGeometryEnabled) {
                                            Text("INVISIBLE MODE")
                                                .font(boldFont)
                                                .foregroundStyle(.white)
                                                .frame(maxWidth: .infinity, alignment: .trailing)
                                        }
                                        .onChange(of: manager.invisibleGeometryEnabled) { _ in
                                            manager.toggleInvisibleGeometry()
                                        }
                                    } label: {
                                        viewOperationBtn(image : "mountain.2", size :30, description: "Display\nMode")
                                    }
                                    
//                                    Button {
//                                        manager.reloadSavedAnchors()
//                                    } label: {
//                                        viewOperationBtn(image : "folder.badge.plus", size :30, description: "Reload")
//                                    }
                                    Button {
                                        manager.saveAllCurrentAnchors()
                                    } label: {
                                        viewOperationBtn(image : "arrow.down.document.fill", size :30, description: "Save")
                                    }
                                    
                                    Button {
                                        showSessionListView = true
                                    } label: {
                                        viewOperationBtn(image : "list.bullet", size :35, description: "Sessions")
                                    }
                                    Button {
                                        isExpandedLocationTrack.toggle()
                                    } label: {
                                      viewOperationBtn(image : "location.magnifyingglass", size :30, description: "Location\nTrack")
                                    }
                                    Button {//isExpandedLocationTrack
                                            showStatusBars.toggle()
                                    } label: {
                                      viewOperationBtn(image : showStatusBars ? "text.bubble.fill" : "text.bubble", size :30, description: "Connection\n Status")
                                    }
                                    
                                    
                                }
                            }
                            .padding(6)
                        }
                        .border(Color.blue, width: 0.3)
                        .fixedSize(horizontal: false, vertical: true)
                        
                        // Buttons to switch tabs
                        HStack {
                            Button {
                                selected_lower_tab = 1
                            } label: {
                                Text("Anchor")
                                    .foregroundStyle(Color.gray)
                                    .padding(.horizontal, 3)
                            }
                            Button {
                                selected_lower_tab = 2
                            } label: {
                                Text("Transition")
                                    .foregroundStyle(Color.gray)
                                    .padding(.horizontal, 3)
                            }
                            Button {
                                selected_lower_tab = 3
                            } label: {
                                Text("Rotation")
                                    .foregroundStyle(Color.gray)
                                    .padding(.horizontal, 3)
                            }
                            Button {
                                selected_lower_tab = 4
                            } label: {
                                Text("Setting")
                                    .foregroundStyle(Color.gray)
                                    .padding(.horizontal, 3)
                            }
                        }
                        .border(Color.gray, width: 0.5)
                    }
                    .padding(.bottom, 30)
                    .ignoresSafeArea()
                    .background(Color.white)
                    
                    
                    
                }
                
            }
            .sheet(isPresented: $showImagePicker) {
                ViewImagePicker(sourceType: .photoLibrary, mediaType: "public.image") { image,url in
                    manager.uploadImage = image
                    manager.uploadImageURL = url
                        }
            }
            .sheet(isPresented: $showMoviePicker) {
                ViewImagePicker(sourceType: .photoLibrary, mediaType: "public.movie") { image,url in
                    manager.uploadVideoURL = url
                        }
            }
            // Session list view
            .sheet(isPresented: $showSessionListView) {
                SessionListView(geospatialManager: manager, isPresented: $showSessionListView)
            }
            // Save session dialog
            .sheet(isPresented: $showSaveSessionDialog) {
                SaveSessionView(isPresented: $showSaveSessionDialog, 
                                anchorCount: currentAnchorCount,
                                onSave: { name, description in
                                    manager.saveNamedSession(name: name, description: description)
                                })
            }
            .onAppear {
                    // Initialize manager values on appear
                    manager.selectedModel = selectedModel
                    manager.selectedMaterialIndex = selectedMaterialIndex
                    manager.material = material
                    
                    // Add observer for showing save session dialog
                    NotificationCenter.default.addObserver(forName: NSNotification.Name("showSaveSessionDialog"), object: nil, queue: .main) { notification in
                        if let userInfo = notification.userInfo,
                           let anchorCount = userInfo["anchorCount"] as? Int {
                            self.currentAnchorCount = anchorCount
                            self.showSaveSessionDialog = true
                        }
                    }
                }
            .alert("AR in the real world", isPresented: $manager.showPrivacyNotice) {
                Button {
                    manager.acceptPrivacyNotice()
                } label: {
                    Text("Get started")
                }
                Link("Learn more", destination: URL(string: "https://developers.google.com/ar/data-privacy")!)
            } message: {
                Text("To power this session, Google will process visual data from your camera.")
            }
            .alert("VPS not available", isPresented: $manager.showVPSUnavailableNotice) {
                Button {
                } label: {
                    Text("Continue")
                }
            } message: {
                Text(
                    "The Google Visual Positioning Service (VPS) is not available at your current "
                    + "location. Location data may not be as accurate.")
            }
        }
        
    }
struct viewBtnWhitePill: View {
    var name: String
    var body: some View{
        ZStack {
            RoundedRectangle(cornerRadius: 35)
                .fill(Color.white)
                .stroke(.blue, lineWidth: 1)
                .frame(width: UIScreen.main.bounds.size.width / 2 - 20 , height: 40)
                .opacity(0.9)
            
            Text(name)
                .foregroundStyle(.black)
                .frame(maxWidth: .infinity)
        }
    }
}

struct DynamicTextBox: View {
    var title: String
    var content: String
    
    var body: some View {
        ZStack(alignment: .leading) {
            RoundedRectangle(cornerRadius: 25)
                .fill(Color.white)
                .stroke(.blue, lineWidth: 1)
                .opacity(0.9)
            
            VStack(alignment: .leading, spacing: 10) {
                Text(title)
                    .foregroundStyle(.mint)
                    .font(.headline)
                
                Divider()
                
                Text(content)
                    .foregroundStyle(.black)
                    .fixedSize(horizontal: false, vertical: true)
                    .lineLimit(nil)
            }
            .padding()
        }
        .padding(3)
        .fixedSize(horizontal: false, vertical: true)
    }
}

struct viewBtnSetAnchor: View {
    var manager: GeospatialManager
    @Binding var showObjSelectionBars: Bool
    var body: some View {
        
       
        
        Button{
            showObjSelectionBars.toggle()
        }
        label: {
            viewOperationBtn(image : "arkit", size :30, description: "Object")
        }
        Button{
            manager.invokeEntityAnimation()
        }
        label: {
            viewOperationBtn(image : "bubbles.and.sparkles", size :30, description: "Animate")
        }
        Button{
            //sth to do
        }
        label: {
            viewOperationBtn(image : "waveform.circle", size :35, description: "Audio")
        }
        Button {
            manager.resetSelectedEntityTransformations()
        } label: {
            viewOperationBtn(image: "gobackward", size: 30, description: "Reset")
        }
        Button {
            manager.removeSelectedEntity()
        } label: {
            viewOperationBtn(image: "play.slash.fill", size: 35, description: "Remove")
        }
        
        Button {
            manager.clearAllAnchors()
            manager.removeAllEntities()
        } label: {
            viewOperationBtn(image : "trash", size :30, description: "Remove All")
        }
    }
}

struct viewBtnLocationTrackLabel: View {
    var info: String
    @State private var isExpandedLocationTrack = false
    var body: some View {
        HStack(){
            if isExpandedLocationTrack {
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 15)
                        .fill(Color.white)
                        .stroke(.blue, lineWidth: 1)
                        .frame(height: 140)
                        .opacity(0.9)
                    Text(info)//manager.trackingLabel
                        .foregroundStyle(.black)
                        .lineLimit(6)
                        .multilineTextAlignment(.leading)
                        .padding(.leading)
                }.padding(.leading)
            }
            if !isExpandedLocationTrack {
                Spacer()
            }
            VStack {
                Spacer()
                Rectangle()
                    .stroke(.blue, lineWidth: 1.5)
                    .fill(Color.white)
                    .frame(width: 30, height: 30)
                    .opacity(0.8)
                    .overlay(
                        Image(systemName: "location.magnifyingglass")
                            .foregroundStyle(Color.black)
                            .scaledToFit()
                    )
            }
        }
        .frame(height: 140)
        .onTapGesture {
            withAnimation {
                isExpandedLocationTrack.toggle()
            }
        }
    }
}

struct viewBtnSetModify: View {
    var manager: GeospatialManager
    
    var body: some View {
        Button {
            manager.enlargeSelectedEntity()
        } label: {
            viewOperationBtn(image: "arrow.up.left.and.arrow.down.right", size: 30, description: "Enlarge")
        }
        Button {
            manager.shrinkSelectedEntity()
        } label: {
            viewOperationBtn(image: "arrow.down.right.and.arrow.up.left", size: 30, description: "Shrink")
        }
        Button {
            manager.moveSelectedEntityUp()
        } label: {
            viewOperationBtn(image: "arrow.up.circle", size: 30, description: "Move Up")
        }
        Button {
            manager.moveSelectedEntityDown()
        } label: {
            viewOperationBtn(image: "arrow.down.circle", size: 30, description: "Move Down")
        }
        
        Button {
            manager.moveSelectedEntityLeft()
        } label: {
            viewOperationBtn(image: "arrow.left.circle", size: 30, description: "Left")
        }
        Button {
            manager.moveSelectedEntityRight()
        } label: {
            viewOperationBtn(image: "arrow.right.circle", size: 30, description: "Right")
        }
        Button {
            manager.moveSelectedEntityForward()
        } label: {
            viewOperationBtn(image: "arrow.forward.circle", size: 30, description: "Forward")
        }
        Button {
            manager.moveSelectedEntityBackward()
        } label: {
            viewOperationBtn(image: "arrow.backward.circle", size: 30, description: "Back")
        }
    }
}

struct viewBtnSetRotation: View {
    var manager: GeospatialManager
    
    var body: some View {
        Button {
            manager.rotateSelectedEntityYLeft()
        } label: {
            viewOperationBtn(image: "rotate.left", size: 30, description: "Rotate Left")
        }
        
        Button {
            manager.rotateSelectedEntityYRight()
        } label: {
            viewOperationBtn(image: "rotate.right", size: 30, description: "Rotate Right")
        }
        Button {
            manager.rotateSelectedEntityXLeft()
        } label: {
            viewOperationBtn(image: "arrow.up", size: 30, description: "Tilt Forward")
        }
        
        Button {
            manager.rotateSelectedEntityXRight()
        } label: {
            viewOperationBtn(image: "arrow.down", size: 30, description: "Tilt Back")
        }
        
        Button {
            manager.rotateSelectedEntityZLeft()
        } label: {
            viewOperationBtn(image: "rotate.left.fill", size: 30, description: "Roll CCW")
        }
        
        Button {
            manager.rotateSelectedEntityZRight()
        } label: {
            viewOperationBtn(image: "rotate.right.fill", size: 30, description: "Roll CW")
        }
    }
}

struct LoadModelImg: View {
    var modelName: String
    @State private var thumbnailImage: UIImage?
    
    var body: some View {
        ZStack {
            if let thumbnail = thumbnailImage {
                Image(uiImage: thumbnail)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 60, height: 60)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            } else {
                // Loading placeholder
                RoundedRectangle(cornerRadius: 8)
                    .fill(Color.gray.opacity(0.3))
                    .frame(width: 60, height: 60)
                    .overlay(
                        VStack {
                            ProgressView()
                            Text(modelName)
                                .font(.caption)
                                .foregroundColor(.gray)
                                .lineLimit(1)
                        }
                    )
            }
        }
        .onAppear {
            loadModelThumbnail()
        }
    }
    
    private func loadModelThumbnail() {
        // First check if we have a pre-rendered thumbnail
        if let thumbnail = UIImage(named: "\(modelName)-thumbnail") {
            self.thumbnailImage = thumbnail
            return
        }
        
        // Use the ARQLThumbnailGenerator for better thumbnail generation
        let thumbnailGenerator = ARQLThumbnailGenerator()
        
        // Try to find the model file with different extensions
        let extensions = "usdz"
        
            if let modelURL = Bundle.main.url(forResource: modelName, withExtension: extensions) {
                // Found model file, generate thumbnail
                if let thumbnail = thumbnailGenerator.thumbnail(for: modelURL, size: CGSize(width: 200, height: 200)) {
                    DispatchQueue.main.async {
                        self.thumbnailImage = thumbnail
                    }
                    return
                }
            }

        
        // Fallback to primitive shapes if the model file can't be found
        createPrimitiveImage()
    }

    // Helper method to create primitive scenes
    private func createPrimitiveImage() {
        // Simple UIKit-based image generation for primitive shapes
        let size = CGSize(width: 120, height: 120)
        let renderer = UIGraphicsImageRenderer(size: size)
        
        let color: UIColor
        let systemName: String
        
        switch modelName.lowercased() {
        case let name where name.contains("cube"):
            color = .systemBlue
            systemName = "cube.fill"
        case let name where name.contains("sphere"):
            color = .systemGreen
            systemName = "circle.fill"
        case let name where name.contains("plane"):
            color = .systemPurple
            systemName = "square.fill"
        case let name where name.contains("monitor"):
            color = .systemGray
            systemName = "rectangle.fill"
        default:
            color = .systemOrange
            systemName = "cube.transparent.fill"
        }
        
        let image = renderer.image { ctx in
            // Draw background
            color.withAlphaComponent(0.3).setFill()
            UIBezierPath(roundedRect: CGRect(origin: .zero, size: size), cornerRadius: 8).fill()
            
            // Draw icon
            let config = UIImage.SymbolConfiguration(pointSize: 60, weight: .regular)
            if let icon = UIImage(systemName: systemName, withConfiguration: config) {
                icon.draw(at: CGPoint(x: (size.width - icon.size.width)/2,
                                     y: (size.height - icon.size.height)/2))
            }
        }
        
        DispatchQueue.main.async {
            self.thumbnailImage = image
        }
    }
}
#Preview {
    ViewCreator()
}

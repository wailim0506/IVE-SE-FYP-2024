//
//  list3dObjDownload.swift
//  fyp2024
//
//  Created by Delta Lamda on 16/1/2025.
//

import SwiftUI
import UIKit

struct viewDownload3dObj: View {
    @EnvironmentObject var locManager: controllerLocation
    var name: String
    var img: String
    var description: String
    var downloadLink: String
    var modelId: String
    
    @State private var needsRefresh = false
    @State private var downloadedFileURL: URL?
    @State private var isARViewPresented = false
//    @State private var showDocumentPicker = false
    
    var body: some View {
        VStack {
            if let url = URL(string: "http://\(ApiConfig.shared.baseURL):8000/uploads/Model/Preview/\(img)") {
                AsyncImage(url: url) { image in
                    
                    RoundedRectangle(cornerRadius: 20)
                        .foregroundStyle(Color.gray.opacity(0.2))
                        .frame(width: 380, height: 120)
                        .overlay{
                            
                            HStack {
                                image.resizable()
                                    .frame(width: 85, height: 85)
                                    .clipShape(Rectangle())
                                    .cornerRadius(CGFloat(8))
                                
                                Spacer()
                                
                                VStack(alignment: .trailing, spacing: 3) {
                                    Text(name)
                                        .foregroundStyle(.primary)
                                        .font(.title2)
                                    Text(description)
                                        .foregroundStyle(.secondary)
                                        .font(.headline)
                                    
                                    Button(action: {
                                      if !checkValid(fileName: downloadLink){
                                          print("Download button tapped")
                                          downloadFile(downloadLink: downloadLink, downloadLinkIMG: img ) { success in
                                                DispatchQueue.main.async {
                                                    if success {
                                                        print("Download successful")
                                                        needsRefresh.toggle()
                                                    } else {
                                                        print("Download failed")
                                                    }
                                                }
                                            }
                                        }else{
                                            print("View button tapped")
                                            isARViewPresented.toggle()
                                        }
                                    })
                                    {
                                        RoundedRectangle(cornerRadius: 10)
                                            .foregroundStyle(Color.colorDarkLofiPink)
                                            .opacity(0.9)
                                            .frame(width: 125, height: 30)
                                            .overlay {
                                                HStack {
                                                    if(checkValid(fileName: downloadLink)){
                                                        HStack {
                                                            Spacer()
                                                            Text("View")
                                                                .foregroundStyle(Color.white)
                                                                .font(.subheadline)
                                                            Spacer().frame(width: 10)
                                                            Image(systemName: "camera.filters")
                                                                .resizable()
                                                                .foregroundStyle(Color.white)
                                                                .frame(width: 20, height: 20)
                                                            Spacer()
                                                        }
                                                        Spacer()
                                                        Button(action: {
                                                            print("Delete button tapped")
                                                            if(deleteFile(fileName: downloadLink, imgFile: img)){
                                                                DispatchQueue.main.async {
                                                                    needsRefresh.toggle()
                                                                }
                                                                print("Deleted (ViewDownload3dObj: Delete button)")
                                                            }else{
                                                                print("Delete fail (ViewDownload3dObj: Delete button)")
                                                            }
                                                        }) {
                                                            Image(systemName: "trash")
                                                                .resizable()
                                                                .foregroundStyle(Color.white)
                                                                .frame(width: 20, height: 20)
                                                                .padding(5)
                                                                .background(
                                                                    RoundedRectangle(cornerRadius: 6)
                                                                        .foregroundStyle(Color.red.opacity(0.8))
                                                                )
                                                        }
                                                    } else {
                                                        Text("Download")
                                                            .foregroundStyle(Color.white)
                                                            .font(.subheadline)
                                                        Image(systemName: "arrow.down.circle")
                                                            .resizable()
                                                            .foregroundStyle(Color.white)
                                                            .frame(width: 20, height: 20)
                                                    }
                                                }
                                            }
                                    }
                                }
                            }
                            .padding(.vertical, 4)
                            .padding(.horizontal, 12)
                        }
                        //Open AR when "View" clicked
                        .fullScreenCover(isPresented: $isARViewPresented) {
                            viewAR(ObjectName: downloadLink, IMGName: img, mId: modelId, locManager: locManager)
                        }
                } placeholder: {
                    ProgressView()
                }
            }
        }
        .id(needsRefresh)
    }
}

//Download file to 3D -> application/document/model, IMG -> application/document/model/img
func downloadFile(downloadLink: String, downloadLinkIMG: String, completion: @escaping (Bool) -> Void) {
    guard let modelURL = URL(string: "http://\(ApiConfig.shared.baseURL):8000/uploads/Model/Model/forIOS/\(downloadLink)") else {
        completion(false)
        return
    }
    
    guard let imageURL = URL(string: "http://\(ApiConfig.shared.baseURL):8000/uploads/Model/Preview/\(downloadLinkIMG)") else {
        completion(false)
        return
    }
    
    guard let documentsDirectory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first else {
        completion(false)
        return
    }
    
    //Open FS -> document
    let modelFolderURL = documentsDirectory.appendingPathComponent("model")
    let imageFolderURL = modelFolderURL.appendingPathComponent("img")
    let modelDestinationURL = modelFolderURL.appendingPathComponent(downloadLink)
    let imageDestinationURL = imageFolderURL.appendingPathComponent(downloadLinkIMG)
    
    // Create directories if they don't exist
    do {
        if !FileManager.default.fileExists(atPath: modelFolderURL.path) {
            //Create folder ../document/model and ../document/model/IMG
            try FileManager.default.createDirectory(at: modelFolderURL, withIntermediateDirectories: true)//../model
            try FileManager.default.createDirectory(at: imageFolderURL, withIntermediateDirectories: true)//../model/IMG
            print("Folders created successfully (viewDownload3dObj: downloadFile)")
        }
    } catch {
        print("Error creating folders: \(error.localizedDescription) (viewDownload3dObj: downloadFile)")
        completion(false)
        return
    }
    
    // Group to track both downloads
    let dispatchGroup = DispatchGroup()
    var downloadSuccess = true
    
    // Download model file
    dispatchGroup.enter()
    let modelTask = URLSession.shared.dataTask(with: modelURL) { data, response, error in
        defer { dispatchGroup.leave() }
        
        if let error = error {
            print("Error downloading model: \(error.localizedDescription)")
            downloadSuccess = false
            return
        }
        
        guard let data = data else {
            print("No model data received")
            downloadSuccess = false
            return
        }
        
        do {
            if !FileManager.default.fileExists(atPath: modelDestinationURL.path) {
                try data.write(to: modelDestinationURL, options: .atomic)
                print("Model downloaded to: \(modelDestinationURL.path)")
            }
        } catch {
            print("Error saving model: \(error.localizedDescription)")
            downloadSuccess = false
        }
    }
    
    // Download image file
    dispatchGroup.enter()
    let imageTask = URLSession.shared.dataTask(with: imageURL) { data, response, error in
        defer { dispatchGroup.leave() }
        
        if let error = error {
            print("Error downloading image: \(error.localizedDescription)")
            downloadSuccess = false
            return
        }
        
        guard let data = data else {
            print("No image data received")
            downloadSuccess = false
            return
        }
        
        do {
            if !FileManager.default.fileExists(atPath: imageDestinationURL.path) {
                try data.write(to: imageDestinationURL, options: .atomic)
                print("Image downloaded to: \(imageDestinationURL.path)")
            }
        } catch {
            print("Error saving image: \(error.localizedDescription)")
            downloadSuccess = false
        }
    }
    
    modelTask.resume()
    imageTask.resume()
    dispatchGroup.notify(queue: .main) {
        completion(downloadSuccess)
    }
}

//Check whether file is exists
func checkValid(fileName: String) -> Bool {
    var exists = false

    guard let documentsDirectory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first else {
        return exists
    }
    let folderURL = documentsDirectory.appendingPathComponent("model")
    let fileURL = folderURL.appendingPathComponent(fileName)
    
    exists = FileManager.default.fileExists(atPath: fileURL.path)
    
    return exists
}

//Delete file
func deleteFile(fileName: String, imgFile: String) -> Bool {
    var deleted = false
    guard let documentsDirectory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first else {
        return deleted
    }
    
    let modelFolderURL = documentsDirectory.appendingPathComponent("model")
    let fileURL = modelFolderURL.appendingPathComponent(fileName)
    
    let imgFolderURL = modelFolderURL.appendingPathComponent("img")
    let imgFileURL = imgFolderURL.appendingPathComponent(imgFile)
    
    do {
        //Model
        if FileManager.default.fileExists(atPath: fileURL.path) {
            try FileManager.default.removeItem(at: fileURL)
            deleted = true
        }
        
        //IMG
        if FileManager.default.fileExists(atPath: imgFileURL.path) {
            try FileManager.default.removeItem(at: imgFileURL)
            deleted = true
        }
        
    } catch {
        print("Error deleting file: \(error.localizedDescription)")
        deleted = false
    }
    
    return deleted
}


//BS Backup System
//func downloadFile(from urlString: String, completion: @escaping (URL?) -> Void) {
//    guard let url = URL(string: urlString) else {
//        completion(nil)
//        return
//    }
//    
//    let task = URLSession.shared.downloadTask(with: url) { localURL, response, error in
//        guard let localURL = localURL, error == nil else {
//            completion(nil)
//            return
//        }
//        
//        do {
//            let fileManager = FileManager.default
//            let documentsURL = fileManager.urls(for: .documentDirectory, in: .userDomainMask)[0]
//            let destinationURL = documentsURL.appendingPathComponent(url.lastPathComponent)
//            
//            if fileManager.fileExists(atPath: destinationURL.path) {
//                try fileManager.removeItem(at: destinationURL)
//            }
//            
//            try fileManager.moveItem(at: localURL, to: destinationURL)
//            completion(destinationURL)
//        } catch {
//            print("File error: \(error)")
//            completion(nil)
//        }
//    }
//    
//    task.resume()
//}

//struct DocumentPicker: UIViewControllerRepresentable {
//    var fileURL: URL
//    
//    func makeUIViewController(context: Context) -> UIDocumentPickerViewController {
//        let picker = UIDocumentPickerViewController(forExporting: [fileURL], asCopy: true)
//        picker.delegate = context.coordinator
//        return picker
//    }
//    
//    func updateUIViewController(_ uiViewController: UIDocumentPickerViewController, context: Context) {}
//    
//    func makeCoordinator() -> Coordinator {
//        Coordinator(self)
//    }
//    
//    class Coordinator: NSObject, UIDocumentPickerDelegate {
//        var parent: DocumentPicker
//        
//        init(_ parent: DocumentPicker) {
//            self.parent = parent
//        }
//        
//        func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
//            // Handle the selected file URLs if needed
//        }
//        
//        func documentPickerWasCancelled(_ controller: UIDocumentPickerViewController) {
//            // Handle the cancellation if needed
//        }
//    }
//}

#Preview {
    viewDownload3dObj(name:"123", img:"JumboFloatingRestaurant.jpg", description:"123", downloadLink: "jumbo_ship_day.glb", modelId: "M00001")
}

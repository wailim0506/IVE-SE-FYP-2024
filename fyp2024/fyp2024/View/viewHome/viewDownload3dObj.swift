//
//  list3dObjDownload.swift
//  fyp2024
//
//  Created by Delta Lamda on 16/1/2025.
//

import SwiftUI
import UIKit

struct viewDownload3dObj: View {
    var name: String
    var image: String
    var description: String
    var downloadLink: String
    
    @State private var needsRefresh = false
    @State private var downloadedFileURL: URL?
//    @State private var showDocumentPicker = false
    
    var body: some View {
        VStack {
            if let url = URL(string: "http://\(ApiConfig.shared.baseURL):8000/uploads/Model/Preview/\(image)") {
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
                                            downloadFile(downloadLink: downloadLink) { success in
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
                                            
                                        }
//                                        downloadFile(from: "http://\(ApiConfig.shared.baseURL):8000/uploads/Model/Model/\(downloadLink)") { url in
//                                            if let url = url {
//                                                DispatchQueue.main.async {
//                                                    print("Download completed, showing document picker")
//                                                    self.downloadedFileURL = url
//                                                    self.showDocumentPicker = true
//                                                }
//                                            } else {
//                                                print("Download failed")
//                                            }
//                                        }
                                    }) {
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
                                                            if(deleteFile(fileName: downloadLink)){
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
                                    
//                                    if let downloadedFileURL = downloadedFileURL {
//                                        Text("File downloaded to: \(downloadedFileURL.path)")
//                                            .foregroundStyle(.secondary)
//                                            .font(.footnote)
//                                    }
                                }
                            }
                            .padding(.vertical, 4)
                            .padding(.horizontal, 12)

                        }
                } placeholder: {
                    ProgressView()
                }
            }
        }
        .id(needsRefresh)
//        .sheet(isPresented: $showDocumentPicker) {
//            if let downloadedFileURL = downloadedFileURL {
//                DocumentPicker(fileURL: downloadedFileURL)
//            }
//        }
    }
}

//Download file to 3D -> application/document/model, IMG -> application/document/model/img
func downloadFile(downloadLink: String, completion: @escaping (Bool) -> Void){
    guard let url = URL(string: "http://\(ApiConfig.shared.baseURL):8000/uploads/Model/Model/forIOS/\(downloadLink)") else {
        completion(false)
        return
    }

    //Open FS -> document
    guard let documentsDirectory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first else {
        completion(false)
        return
    }
    let folderURL = documentsDirectory.appendingPathComponent("model")
    let imageFolderURL = folderURL.appendingPathComponent("img") //../model/IMG
    let destinationURL = folderURL.appendingPathComponent(downloadLink)
    
    //Check whether the folder is exists
    do {
        if !FileManager.default.fileExists(atPath: folderURL.path) {
            //Create folder ../document/model and ../document/model/IMG
            try FileManager.default.createDirectory(at: folderURL, withIntermediateDirectories: true)
            try FileManager.default.createDirectory(at: imageFolderURL, withIntermediateDirectories: true)
            print("Folder created successfully (viewDownload3dObj: downloadFile).")
        }
        
        // Check if file already exists
        if FileManager.default.fileExists(atPath: destinationURL.path) {
            print("File already exists at \(destinationURL.path) (viewDownload3dObj: downloadFile)")
            completion(true)
            return
        }
            
        } catch {
            print("Error creating folder: \(error.localizedDescription) (viewDownload3dObj: downloadFile)")
            completion(false)
            return
        }
        
        // Asynchronous download using URLSession
        let task = URLSession.shared.dataTask(with: url) { data, response, error in
            DispatchQueue.main.async {
                if let error = error {
                    print("Error downloading file: \(error.localizedDescription) (viewDownload3dObj: downloadFile)")
                    completion(false)
                    return
                }
                
                guard let data = data else {
                    print("No data received (viewDownload3dObj: downloadFile)")
                    completion(false)
                    return
                }
                
                do {
                    try data.write(to: destinationURL, options: .atomic)
                    print("File downloaded successfully to: \(destinationURL.path) (viewDownload3dObj: downloadFile)")
                    completion(true)
                } catch {
                    print("Error saving file: \(error.localizedDescription) (viewDownload3dObj: downloadFile)")
                    completion(false)
                }
            }
        }
    task.resume()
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
func deleteFile(fileName: String) -> Bool {
    var deleted = false
    guard let documentsDirectory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first else {
        return deleted
    }
    let folderURL = documentsDirectory.appendingPathComponent("model")
    let fileURL = folderURL.appendingPathComponent(fileName)
    
    do {
        try FileManager.default.removeItem(at: fileURL)
        deleted = true
    } catch {
        print("Error deleting file: \(error.localizedDescription)")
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
    viewDownload3dObj(name:"123", image:"JumboFloatingRestaurant.jpg", description:"123", downloadLink: "jumbo_ship_day.glb")
}

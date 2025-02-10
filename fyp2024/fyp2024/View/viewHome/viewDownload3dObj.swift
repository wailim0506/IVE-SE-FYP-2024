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
    
    @State private var downloadedFileURL: URL?
    @State private var showDocumentPicker = false
    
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
                                        print("Download button tapped")
                                        downloadFile(from: "http://\(ApiConfig.shared.baseURL):8000/uploads/Model/Model/\(downloadLink)") { url in
                                            if let url = url {
                                                DispatchQueue.main.async {
                                                    print("Download completed, showing document picker")
                                                    self.downloadedFileURL = url
                                                    self.showDocumentPicker = true
                                                }
                                            } else {
                                                print("Download failed")
                                            }
                                        }
                                    }) {
                                        RoundedRectangle(cornerRadius: 10)
                                            .foregroundStyle(Color.colorDarkLofiPink)
                                            .opacity(0.9)
                                            .frame(width: 120, height: 30)
                                            .overlay {
                                                HStack {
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
                                    
                                    if let downloadedFileURL = downloadedFileURL {
                                        Text("File downloaded to: \(downloadedFileURL.path)")
                                            .foregroundStyle(.secondary)
                                            .font(.footnote)
                                    }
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
        .sheet(isPresented: $showDocumentPicker) {
            if let downloadedFileURL = downloadedFileURL {
                DocumentPicker(fileURL: downloadedFileURL)
            }
        }
    }
}

func downloadFile(from urlString: String, completion: @escaping (URL?) -> Void) {
    guard let url = URL(string: urlString) else {
        completion(nil)
        return
    }
    
    let task = URLSession.shared.downloadTask(with: url) { localURL, response, error in
        guard let localURL = localURL, error == nil else {
            completion(nil)
            return
        }
        
        do {
            let fileManager = FileManager.default
            let documentsURL = fileManager.urls(for: .documentDirectory, in: .userDomainMask)[0]
            let destinationURL = documentsURL.appendingPathComponent(url.lastPathComponent)
            
            if fileManager.fileExists(atPath: destinationURL.path) {
                try fileManager.removeItem(at: destinationURL)
            }
            
            try fileManager.moveItem(at: localURL, to: destinationURL)
            completion(destinationURL)
        } catch {
            print("File error: \(error)")
            completion(nil)
        }
    }
    
    task.resume()
}

struct DocumentPicker: UIViewControllerRepresentable {
    var fileURL: URL
    
    func makeUIViewController(context: Context) -> UIDocumentPickerViewController {
        let picker = UIDocumentPickerViewController(forExporting: [fileURL], asCopy: true)
        picker.delegate = context.coordinator
        return picker
    }
    
    func updateUIViewController(_ uiViewController: UIDocumentPickerViewController, context: Context) {}
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator: NSObject, UIDocumentPickerDelegate {
        var parent: DocumentPicker
        
        init(_ parent: DocumentPicker) {
            self.parent = parent
        }
        
        func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
            // Handle the selected file URLs if needed
        }
        
        func documentPickerWasCancelled(_ controller: UIDocumentPickerViewController) {
            // Handle the cancellation if needed
        }
    }
}

#Preview {
    viewDownload3dObj(name:"123", image:"JumboFloatingRestaurant.jpg", description:"123", downloadLink: "jumbo_ship_day.glb")
}

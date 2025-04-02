//
//  viewSetting.swift
//  fyp2024
//
//  Created by Delta Lamda on 15/1/2025.
//

import SwiftUI

struct viewSetting: View {
    @EnvironmentObject var userModel: UserModel
    let userDefault = UserDefaults.standard
    @State private var isDarkMode: Bool {
        didSet {
            userDefault.set(isDarkMode, forKey: "isDarkMode")
            UIApplication.shared.windows.first?.overrideUserInterfaceStyle = isDarkMode ? .dark : .light
        }
    }
        
    init() {
        _isDarkMode = State(initialValue: UserDefaults.standard.bool(forKey: "isDarkMode"))
    }
    
    var body: some View {
        ZStack {
            Color(.systemGray6)
                .edgesIgnoringSafeArea(.all)
            ScrollView{
                VStack(alignment: .leading) {
                    
                    Text("Appearance")
                        .font(.system(size: 20))
                        .foregroundColor(.primary)
                    Rectangle()
                        .fill(Color(.systemBackground))
                        .frame(width: 370, height: 50)
                        .cornerRadius(8)
                        .overlay(
                            HStack {
                                Text("Dark Mode")
                                    .font(.system(size: 16))
                                Spacer()
                                Toggle("", isOn: $isDarkMode)
                                    .frame(width: 50)
                            }
                                .padding(.horizontal, 20)
                        )
                    Text("Storage Space")
                        .font(.system(size: 19))
                        .foregroundColor(.primary)
                    Rectangle()
                        .fill(Color(.systemBackground))
                        .frame(width: 370, height: 100)
                        .cornerRadius(8)
                        .overlay(
                            VStack{
                                HStack {
                                    Text("Modeles: " + calculateFolderSize(folderName: "model"))
                                        .font(.system(size: 16))
                                        .foregroundColor(.primary)
                                    Spacer()
                                    Button(action: {
                                        deleteFolderContents(folderName: "model")
                                    }) {
                                        Text("Delete")
                                            .font(.system(size: 16))
                                            .padding(8)
                                            .background(Color.pink)
                                            .foregroundColor(.white)
                                            .cornerRadius(5)
                                    }
                                }
                                .padding(.horizontal, 20)
                                
                                Divider()
                                    .background(Color(.separator))
                                
                                HStack {
                                    Text("Records: " + calculateFolderSize(folderName: "records"))
                                        .font(.system(size: 16))
                                        .foregroundColor(.primary)
                                    Spacer()
                                    Button(action: {
                                        deleteFolderContents(folderName: "records")
                                    }) {
                                        Text("Delete")
                                            .font(.system(size: 16))
                                            .padding(8)
                                            .background(Color.pink)
                                            .foregroundColor(.white)
                                            .cornerRadius(5)
                                    }
                                }
                                .padding(.horizontal, 20)
                            }
                        )
                    
                    if (userModel.getAccStatus()){
                        VStack {
                            Text("")
                                .font(.system(size: 20))
                                .foregroundColor(.primary)
                            
                            Rectangle()
                                .fill(Color(.systemBackground))
                                .frame(width: 370, height: 50)
                                .cornerRadius(8)
                                .overlay(
                                    Button(action: {
                                        userModel.logout()
                                    }) {
                                        Text("Logout")
                                            .foregroundColor(.primary)
                                            .font(.system(size: 20))
                                    }
                                )
                        }
                    }
                    
                    Spacer()
                }
                .padding()
            }
            .navigationTitle("Setting")
        }
        .preferredColorScheme(isDarkMode ? .dark : .light)
        .onAppear {
            UIApplication.shared.windows.first?.overrideUserInterfaceStyle = isDarkMode ? .dark : .light
        }
    }
}

//Calculate folder size
func calculateFolderSize(folderName: String) -> String {
    guard let documentsDirectory = try? FileManager.default.url(for: .documentDirectory,
                                                              in: .userDomainMask,
                                                              appropriateFor: nil,
                                                              create: false) else {
        return "0.00 MB"
    }
    
    let folderURL = documentsDirectory.appendingPathComponent(folderName)
    guard FileManager.default.fileExists(atPath: folderURL.path) else {
        return "0.00 MB"
    }
    
    //Calculate all files space
    do {
        let contents = try FileManager.default.contentsOfDirectory(at: folderURL,
                                                                 includingPropertiesForKeys: [.fileSizeKey, .isDirectoryKey],
                                                                 options: [.skipsHiddenFiles])
        
        var totalSizeInBytes: UInt64 = 0
        
        for url in contents {
            let resourceValues = try url.resourceValues(forKeys: [.fileSizeKey, .isDirectoryKey])
            
            if let fileSize = resourceValues.fileSize, resourceValues.isDirectory == false {
                totalSizeInBytes += UInt64(fileSize)
            }
            
            if resourceValues.isDirectory == true {
                let subfolderName = url.lastPathComponent
                if let subfolderSize = Double(calculateFolderSize(folderName: "\(folderName)/\(subfolderName)").replacingOccurrences(of: " MB", with: "")) {
                    totalSizeInBytes += UInt64(subfolderSize * 1024 * 1024)
                }
            }
        }
        
        let totalSizeInMB = Double(totalSizeInBytes) / (1024 * 1024)
        return String(format: "%.2f MB", totalSizeInMB)
        
    } catch {
        return "0.00 MB"
    }
}

//Delete files in folder
func deleteFolderContents(folderName: String) {
    guard let documentsDirectory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first else {
        print("Unable to access Documents directory")
        return
    }
    
    let folderURL = documentsDirectory.appendingPathComponent(folderName)
    
    do {
        guard FileManager.default.fileExists(atPath: folderURL.path) else {
            print("Folder '\(folderName)' does not exist")
            return
        }
        
        let contents = try FileManager.default.contentsOfDirectory(at: folderURL,
                                                                 includingPropertiesForKeys: nil,
                                                                 options: [])
        
        // Delete item
        for itemURL in contents {
            try FileManager.default.removeItem(at: itemURL)
            print("Deleted: \(itemURL.lastPathComponent)")
        }
        
        print("Successfully deleted all contents in '\(folderName)'")
        
    } catch {
        print("Error deleting folder contents: \(error.localizedDescription)")
    }
}

#Preview {
    viewSetting()
}

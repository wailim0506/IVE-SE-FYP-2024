//
//  viewActivityRecord.swift
//  fyp2024
//
//  Created by Delta Lamda on 19/12/2024.
//

import SwiftUI

struct viewActivityRecordList: View {
    @State private var recordFolders: [String] = []
    
    var rectangleBg: some View {
        RoundedRectangle(cornerRadius: 35)
            .foregroundStyle(Color.colorDarkLofiPink)
            .opacity(0.3)
            .frame(width: 360, height: 120)
    }
    
    var body: some View {
        VStack {
            ForEach(recordFolders, id: \.self) { folderName in
                let visitInfo = getVisitInfo(from: folderName)
                viewActivityRecord(
                    image: getImageName(from: folderName),
                    date: formatDate(from: folderName),
                    time: formatTime(from: folderName),
                    latitude: visitInfo.latitude,
                    longitude: visitInfo.longitude,
                    place: visitInfo.placeName,
                    filename: visitInfo.timestamp,
                    onDelete: {
                        //If delete button is clicked update the list
                        refreshList()
                    }
                )
            }
        }
        .onAppear {
            refreshList()
        }
    }
    
    //refresh the list
    private func refreshList() {
        recordFolders = getRecordFolders()
    }
}

//Open folder ../records
func getRecordFolders() -> [String] {
    let fileManager = FileManager.default
    let documentsURL = fileManager.urls(for: .documentDirectory, in: .userDomainMask)[0]
    let recordsURL = documentsURL.appendingPathComponent("records")
    
    do {
        let folderURLs = try fileManager.contentsOfDirectory(at: recordsURL, includingPropertiesForKeys: nil)
        let folderNames = folderURLs.map { $0.lastPathComponent }
        
        return folderNames.sorted { (first: String, second: String) -> Bool in
            return first > second
        }
    } catch {
        return []
    }
}

//Get date from folder name
func formatDate(from folderName: String) -> String {
    let month = folderName.prefix(2)
    let day = folderName.dropFirst(2).prefix(2)
    let year = folderName.dropFirst(4).prefix(2)
    return "\(month)/\(day)/\("20"+year)"
}

//Get time from folder name
func formatTime(from folderName: String) -> String {
    let hour = folderName.dropFirst(6).prefix(2)
    let minute = folderName.dropFirst(8).prefix(2)
    let second = folderName.dropFirst(10).prefix(2)
    return "\(hour):\(minute):\(second)"
}

//Get img path
func getImageName(from folderName: String) -> String {
    let fileManager = FileManager.default
    let documentsURL = fileManager.urls(for: .documentDirectory, in: .userDomainMask)[0]
    let folderURL = documentsURL.appendingPathComponent("records/\(folderName)")
    let imagePath = folderURL.appendingPathComponent("IMG.png")
    
    if fileManager.fileExists(atPath: imagePath.path) {
        return imagePath.path
    }
    
    return "defaultImage"
}

//Get data from JSON
func getVisitInfo(from folderName: String) -> (placeName: String, timestamp: String, latitude: String, longitude: String) {
    let fileManager = FileManager.default
    let documentsURL = fileManager.urls(for: .documentDirectory, in: .userDomainMask)[0]
    let jsonURL = documentsURL.appendingPathComponent("records/\(folderName)/visitInfo.json")
    
    do {
        let jsonData = try Data(contentsOf: jsonURL)
        if let json = try JSONSerialization.jsonObject(with: jsonData) as? [String: Any] {
            let placeName = json["name"] as? String ?? "Unknown Place"
            let timestamp = json["timestamp"] as? String ?? "Unknown date"
            let latitude = (json["latitude"] as? Double).map { String($0) } ?? ""
            let longitude = (json["longitude"] as? Double).map { String($0) } ?? ""
            return (placeName: placeName, timestamp: timestamp, latitude: latitude, longitude: longitude)
        }
    } catch {
        print("Error reading JSON: \(error)")
    }
    
    return (placeName: "Unknown Place", timestamp: "Unknown date", latitude: "", longitude: "")
}

#Preview {
    viewActivityRecordList()
}

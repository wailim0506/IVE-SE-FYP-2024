//
//  viewActivityRecord.swift
//  fyp2024
//
//  Created by Delta Lamda on 19/1/2025.
//
import SwiftUI

struct viewActivityRecord: View {
    var image: String
    var date: String
    var time: String
    var latitude: String
    var longitude: String
    var place: String
    var filename: String
    let onDelete: () -> Void
    
    @State private var isExpanded = false
    @State private var isShowingPhoto = false
    @State private var isShowingMap = false
    
    var rectangleBg: some View {
        RoundedRectangle(cornerRadius: 35)
            .foregroundStyle(Color.colorDarkLofiPink)
            .opacity(0.3)
            .frame(width: 360, height: isExpanded ? 250 : 120)
    }
    
    var body: some View {
        VStack {
            rectangleBg
                .overlay {
                    VStack {
                        HStack(alignment: .top) {
                            //Read img from img path
                            Image(uiImage: UIImage(contentsOfFile: image) ?? UIImage())
                                .resizable()
                                .frame(width: 85, height: 85)
                                .clipShape(Circle())
                                .overlay {
                                    Circle().stroke(Color.white, lineWidth: 5)
                                }
                                .padding(.leading, 24)
                            Spacer()
                            VStack(alignment: .trailing, spacing: 1) {
                                Text(place)
                                    .bold()
                                    .font(.title)
                                    .foregroundColor(.primary)
                                
                                Text("Date: " + date)
                                    .foregroundColor(.secondary)
                                Text("Time: " + time)
                                    .foregroundColor(.secondary)
                            }
                            .padding(.trailing, 24)
                        }
                        .padding(1)
                        
                        if isExpanded {
                            HStack {
                                Button(action: {
                                            // Toggle the state to show the full-screen cover
                                            isShowingPhoto = true
                                        }) {
                                            RoundedRectangle(cornerRadius: 20)
                                                .foregroundStyle(Color.colorDarkLofiPink) // Ensure this color is defined in your project
                                                .opacity(0.4)
                                                .frame(width: 120, height: 100)
                                                .overlay(
                                                    VStack {
                                                        Image(systemName: "video.circle")
                                                            .foregroundStyle(Color.white)
                                                            .font(Font.system(size: 50))
                                                        Text("Replay")
                                                            .font(.body)
                                                            .foregroundColor(.secondary)
                                                            .padding(.top, 6.0)
                                                    }
                                                    .padding(5)
                                                )
                                        }
                                        .fullScreenCover(isPresented: $isShowingPhoto) {
                                            ViewPhoto(
                                                placeName: place,
                                                latitude: latitude,
                                                longitude: longitude,
                                                imgPath: filename,
                                                date: date,
                                                time: time
                                            )
                                        }
                                
                                Button(action: {
                                    isShowingMap = true
                                }) {
                                    RoundedRectangle(cornerRadius: 20)
                                        .foregroundStyle(Color.colorDarkLofiPink)
                                        .opacity(0.4)
                                        .frame(width: 120, height: 100)
                                        .overlay(
                                            VStack {
                                                Image(systemName: "location.circle.fill")
                                                    .foregroundStyle(Color.white)
                                                    .font(Font.system(size: 50))
                                                Text("Find Location")
                                                    .font(.body)
                                                    .foregroundColor(.secondary)
                                                    .multilineTextAlignment(.center)
                                                    .padding(.top, 6.0)
                                            }
                                                .padding(5)
                                        )
                                }
                                .fullScreenCover(isPresented: $isShowingMap) {
                                    ViewLocation(
                                        latitude: Double(latitude) ?? 0.0,
                                        longitude: Double(longitude) ?? 0.0,
                                        placeName: place
                                    )
                                }
                                
                                Button(action: {
                                    if(deleteFolder(folderName: filename)){
                                        print("Delete folder success")
                                        //Update list
                                        onDelete()
                                    }else {
                                        print("Delete folder fail")
                                    }
                                }) {
                                    RoundedRectangle(cornerRadius: 20)
                                        .foregroundStyle(Color.red)
                                        .opacity(0.4)
                                        .frame(width: 80, height: 100)
                                        .overlay(
                                            VStack{
                                                VStack(alignment: .center, spacing: 1) {
                                                    Image(systemName: "trash.circle")
                                                        .foregroundStyle(Color.white)
                                                        .font(Font.system(size: 45))
                                                        .frame(alignment: .center)
                                                        .padding(.top, 5.0)
                                                        
                                                    
                                                    Text("Delete")
                                                        .font(.body)
                                                        .foregroundColor(.secondary)
                                                        .multilineTextAlignment(.center)
                                                        .padding(.top, 8.0)
                                                }
                                                    .padding(7)
                                            }
                                        )
                                }
                            }
                            .padding(.top, 10)
                        }
                    }
                }
                .onTapGesture {
                    withAnimation {
                        isExpanded.toggle()
                    }
                }
        }
    }
    
    //Delete folder
    func deleteFolder(folderName: String) -> Bool {
        var deleted = false
        guard let documentsDirectory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first else {
            return deleted
        }
        
        let recordsFolderURL = documentsDirectory.appendingPathComponent("records")
        let fileURL = recordsFolderURL.appendingPathComponent(folderName)
        
        do {
            if FileManager.default.fileExists(atPath: fileURL.path) {
                try FileManager.default.removeItem(at: fileURL)
                deleted = true
            }
        } catch {
            print("Error deleting file: \(error.localizedDescription)")
            deleted = false
        }
        
        return deleted
    }
}



//#Preview {
//    viewActivityRecord(image: "imageTempleStreet", date: "11/12/22", time: "12:15", place: "Temple Street", filename: "null", onDelete: () -> Void)
//}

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
    var place: String
    
    @State private var isExpanded = false
    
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
                            Image(image)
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
                                    // Action for first button
                                }) {
                                    RoundedRectangle(cornerRadius: 35)
                                        .foregroundStyle(Color.colorDarkLofiPink)
                                        .opacity(0.4)
                                        .frame(width: 150, height: 100)
                                        .overlay(
                                            VStack{
                                                VStack(alignment: .center, spacing: 1) {
                                                    Image(systemName: "video.circle")
                                                        .foregroundStyle(Color.white)
                                                        .font(Font.system(size: 50))
                                                        .frame(alignment: .center)
                                                        
                                                    
                                                    Text("Replay")
                                                        .font(.body)
                                                        .foregroundColor(.secondary)
                                                        .multilineTextAlignment(.center)
                                                        .padding(.top, 6.0)
                                                }
                                                    .padding(5)
                                            }
                                        )
                                }
                                
                                Button(action: {
                                    // Action for second button
                                }) {
                                    RoundedRectangle(cornerRadius: 35)
                                        .foregroundStyle(Color.colorDarkLofiPink)
                                        .opacity(0.4)
                                        .frame(width: 150, height: 100)
                                        .overlay(
                                            VStack{
                                                VStack(alignment: .center, spacing: 1) {
                                                    Image(systemName: "location.circle.fill")
                                                        .foregroundStyle(Color.white)
                                                        .font(Font.system(size: 50))
                                                        .frame(alignment: .center)
                                                        
                                                    
                                                    Text("Find Location")
                                                        .font(.body)
                                                        .foregroundColor(.secondary)
                                                        .multilineTextAlignment(.center)
                                                        .padding(.top, 6.0)
                                                }
                                                    .padding(5)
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
}

#Preview {
    viewActivityRecord(image: "imageTempleStreet", date: "11/12/22", time: "12:15", place: "Temple Street")
}

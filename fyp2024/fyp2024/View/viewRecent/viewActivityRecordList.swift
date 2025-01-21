//
//  viewActivityRecord.swift
//  fyp2024
//
//  Created by Delta Lamda on 19/12/2024.
//

import SwiftUI

struct viewActivityRecordList: View {
    var rectangleBg: some View {
            RoundedRectangle(cornerRadius: 35)
            .foregroundStyle(Color.colorDarkLofiPink)
            .opacity(0.3)
                .frame(width: 360, height: 120)
        }
    
    
    var body: some View {
        VStack (alignment: .center, spacing: 8){
            
            viewActivityRecord(image: "imageTempleStreet", date: "11/12/22", time: "12:15", place: "Temple Street")
            viewActivityRecord(image: "imageBlueHouse", date: "11/12/22", time: "12:15", place: "Blue House")
        }
        
        
        
            
    }
}

#Preview {
    viewActivityRecordList()
}

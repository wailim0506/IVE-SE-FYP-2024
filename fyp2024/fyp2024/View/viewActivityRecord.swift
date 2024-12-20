//
//  viewActivityRecord.swift
//  fyp2024
//
//  Created by Delta Lamda on 19/12/2024.
//

import SwiftUI

struct viewActivityRecord: View {
    var body: some View {
        VStack (alignment: .center, spacing: 42){
            HStack(alignment: .top){
                Image("BlueHouse")
                    .resizable()
                    .frame(width: 80, height: 80)
                    .clipShape(Circle())
                    .overlay{
                        Circle().stroke(Color.green, lineWidth: 6)
                    }
                
                VStack(alignment: .leading, spacing: 5) {
                    Text("Blue House")
                        .bold()
                        .font(.title)
                        .foregroundColor(.primary)
                    
                    Text("Date: 12/12/21")
                        .foregroundColor(.secondary)
                    Text("Time: 16:55")
                        .foregroundColor(.secondary)
                }
                .padding(.leading, 20.0)
                
            }.overlay{
                Rectangle().foregroundStyle(Color.secondary).opacity(0.2)
                    .cornerRadius(35)
                    .frame(width: 360, height: 120)
            }
            HStack(alignment: .top){
                Image("templeStreet")
                    .resizable()
                    .frame(width: 80, height: 80)
                    .clipShape(Circle())
                    .overlay{
                        Circle().stroke(Color.green, lineWidth: 6)
                    }
                
                VStack(alignment: .leading, spacing: 5) {
                    Text("Temple Street")
                        .bold()
                        .font(.title)
                        .foregroundColor(.primary)
                    
                    Text("Date: 11/12/22")
                        .foregroundColor(.secondary)
                    Text("Time: 12:15")
                        .foregroundColor(.secondary)
                }
                .padding(.leading, 20.0)
                
            }.overlay{
                Rectangle().foregroundStyle(Color.secondary).opacity(0.2)
                    .cornerRadius(35)
                    .frame(width: 360, height: 120)
            }
            
        }
        
        
        
            
    }
}

#Preview {
    viewActivityRecord()
}

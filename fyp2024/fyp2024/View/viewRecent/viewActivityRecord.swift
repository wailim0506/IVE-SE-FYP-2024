//
//  viewActivityRecord.swift
//  fyp2024
//
//  Created by Delta Lamda on 19/12/2024.
//

import SwiftUI

struct viewActivityRecord: View {
    var rectangleBg: some View {
            RoundedRectangle(cornerRadius: 35)
            .foregroundStyle(Color.colorDarkLofiPink)
            .opacity(0.3)
                .frame(width: 360, height: 120)

                
        }
    
    
    var body: some View {
        VStack (alignment: .center, spacing: 8){
            rectangleBg
                .overlay{
                    HStack(alignment: .top){
                        Image("imageTempleStreet")
                            .resizable()
                            .frame(width: 85, height: 85)
                            .clipShape(Circle())
                            .overlay{
                                Circle().stroke(Color.green, lineWidth: 5)
                            }
                            .padding(.leading, 24)
                        Spacer()
                        VStack(alignment: .trailing, spacing: 1) {
                            Text("Temple Street")
                                .bold()
                                .font(.title)
                                .foregroundColor(.primary)
                            
                            Text("Date: 11/12/22")
                                .foregroundColor(.secondary)
                            Text("Time: 12:15")
                                .foregroundColor(.secondary)
                        }
                        .padding(.trailing, 24)
                        
                    }.padding(1)
                }
            rectangleBg
                .overlay{
                    HStack(alignment: .top){
                        Image("imageBlueHouse")
                            .resizable()
                            .frame(width: 85, height: 85)
                            .clipShape(Circle())
                            .overlay{
                                Circle().stroke(Color.green, lineWidth: 5)
                            }
                            .padding(.leading, 24)
                        Spacer()
                        VStack(alignment: .trailing, spacing: 1) {
                            Text("BlueHouse")
                                .bold()
                                .font(.title)
                                .foregroundColor(.primary)
                            
                            Text("Date: 11/12/22")
                                .foregroundColor(.secondary)
                            Text("Time: 12:15")
                                .foregroundColor(.secondary)
                        }
                        .padding(.trailing, 24)
                        
                    }.padding(1)
                }
            
        }
        
        
        
            
    }
}

#Preview {
    viewActivityRecord()
}

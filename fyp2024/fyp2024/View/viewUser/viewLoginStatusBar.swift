//
//  viewLoginStatusBar.swift
//  fyp2024
//
//  Created by Delta Lamda on 10/2/2025.
//

import SwiftUI

struct viewLoginStatusBar: View {
    @EnvironmentObject var userModel: UserModel
    
    var body: some View {
        Rectangle()
            .cornerRadius(20)
            .frame(width: 370, height: 120)
            .foregroundStyle(Color.white)
            .overlay{
                HStack(alignment: .top){
                    
                    Image("iconEggplant")
                        .resizable()
                        .frame(width: 80, height: 80)
                        .clipShape(Circle())
                        .overlay{
                            Circle().stroke(.colorLofiPink, lineWidth: 6)
                        }
                    
                    VStack(alignment: .leading, spacing: 10) {
                        Text(userModel.isLoggedIn ? userModel.username : "Login")
                            .bold()
                            .font(.title)
                            .foregroundColor(Color.primary)
                        
                        Text("Explore time and space")
                            .foregroundColor(Color.secondary)
                    }
                    .padding(.leading, 10.0)
                    
                }
            }
    }
}

#Preview {
    viewLoginStatusBar().environmentObject(UserModel())
}

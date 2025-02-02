//
//  viewLogin.swift
//  fyp2024
//
//  Created by Delta Lamda on 15/1/2025.
//

import SwiftUI

struct viewLogin: View {
    var body: some View {
        VStack (alignment: .leading) {
            Spacer()
            VStack{
           
                ViewTextField(width: 350, hintText:  "Username")
                ViewTextField(width: 350, hintText:  "Password")
                
            }
            
            Spacer()
        }
            .padding()
            .navigationTitle("Login")
        
    }
        
}

#Preview {
    viewLogin()
}

//
//  viewLogin.swift
//  fyp2024
//
//  Created by Delta Lamda on 15/1/2025.
//
import SwiftUI

struct viewLogin: View {
    @State private var username: String = ""
    @State private var password: String = ""
    @State private var loginError: LoginError?
    @State private var loginSuccess: Bool = false
    
    var body: some View {
        VStack(alignment: .leading) {
            Spacer()
            VStack {
                ViewTextField(width: 350, hintText: "Username", text: $username)
                ViewTextField(width: 350, hintText: "Password", text: $password)
                
                HStack {
                    Button(action: {
                        controllerLogin.login(username: username, password: password) { result in
                            switch result {
                            case .success(let user):// Handle successful login, e.g., navigate to another screen
                                print("Login successful: \(user)")
                                loginSuccess = true

                            case .failure(let error):// Handle login failure, e.g., show an error message
                                loginError = LoginError(message: error.localizedDescription)
                                print("Login failed: \(error.localizedDescription)")
                            }
                        }
                    }) {
                        Text("Login")
                            .foregroundStyle(Color.purple)
                            .font(.subheadline)
                            .padding(.horizontal, 8)
                            .padding(10)
                            .overlay {
                                RoundedRectangle(cornerRadius: 15)
                                    .stroke(Color.colorLofiPink, lineWidth: 3.5)
                                    .opacity(0.8)
                            }
                    }
                    .alert(item: $loginError) { error in
                        Alert(title: Text("Login Error"), message: Text(error.message), dismissButton: .default(Text("OK")))
                    }
                    
                    Button {
                        // Handle register action
                        downloadFile(from: "http://localhost:8000/uploads/Model/Model/jumbo_ship_day.glb")
                    } label: {
                        Text("Register")
                            .foregroundStyle(Color.purple)
                            .font(.subheadline)
                            .padding(.horizontal, 8)
                            .padding(10)
                            .overlay {
                                RoundedRectangle(cornerRadius: 15)
                                    .stroke(Color.colorLofiPink, lineWidth: 3.5)
                                    .opacity(0.8)
                            }
                    }
                }
            }
            Spacer()
        }
        .fullScreenCover(isPresented: $loginSuccess) {
            ContentView()
        }
    }
}

struct LoginError: Identifiable {
    let id = UUID()
    let message: String
}

#Preview {
    viewLogin()
}

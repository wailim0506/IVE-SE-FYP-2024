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
    @State private var showAlert: Bool = false
    @State private var alertMessage: String = ""
    @State private var alertTitle: String = ""
    @State private var isRegisterMode: Bool = false
    @State private var confirmPassword: String = ""
    @State private var email: String = ""
    @EnvironmentObject var userModel: UserModel
    
    var body: some View {
        VStack(alignment: .leading) {
            Spacer()
            VStack {
                ViewTextField(width: 350, hintText: "Username", text: $username)
                
                if isRegisterMode {
                    ViewTextField(width: 350, hintText: "Email", text: $email)
                }
                
                ViewTextField(width: 350, hintText: "Password", text: $password)
                
                if isRegisterMode {
                    ViewTextField(width: 350, hintText: "Confirm Password", text: $confirmPassword)
                }
                
                HStack {
                    if !isRegisterMode {
                        Button(action: {
                            controllerLogin.login(username: username, password: password) { result in
                                switch result {
                                case .success(let user):
                                    print("Login successful: \(user)")
                                    loginSuccess = true
                                    alertTitle = "Login Successful"
                                    alertMessage = "Welcome, \(username)!"
                                    showAlert = true
                                    userModel.login(username: username)
                                    
                                case .failure(let error):
                                    loginError = LoginError(message: error.localizedDescription)
                                    alertTitle = "Login Error"
                                    alertMessage = error.localizedDescription
                                    showAlert = true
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
                        .alert(isPresented: $showAlert) {
                            Alert(
                                title: Text(alertTitle),
                                message: Text(alertMessage),
                                dismissButton: .default(Text("OK")) {
                                    if loginSuccess {
                                        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene {
                                            if let window = windowScene.windows.first {
                                                window.rootViewController = UIHostingController(rootView: ContentView().environmentObject(userModel))
                                                window.makeKeyAndVisible()
                                            }
                                        }
                                    }
                                }
                            )
                        }
                    }
                    
                    if isRegisterMode {
                        Button(action: {
                            if password == confirmPassword {
                                controllerLogin.register(username: username, email: email, password: password) { result in
                                    switch result {
                                    case .success(let user):
                                        alertTitle = "Registration Successful"
                                        alertMessage = "Account created for \(username)!"
                                        showAlert = true
                                        isRegisterMode = false // Switch back to login mode
                                    case .failure(let error):
                                        alertTitle = "Registration Error"
                                        alertMessage = error.localizedDescription
                                        showAlert = true
                                    }
                                }
                            } else {
                                alertTitle = "Error"
                                alertMessage = "Passwords do not match"
                                showAlert = true
                            }
                        }) {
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
                    
                    Button {
                        isRegisterMode.toggle()
                    } label: {
                        Text(isRegisterMode ? "Back to Login" : "Register")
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
            ContentView().environmentObject(userModel)
        }
    }
}

#Preview {
    viewLogin().environmentObject(UserModel())
}

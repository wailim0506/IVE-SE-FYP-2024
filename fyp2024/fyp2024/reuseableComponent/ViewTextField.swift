//
//  ViewTextField.swift
//  fyp2024
//
//  Created by Delta Lamda on 19/1/2025.
//

import SwiftUI

struct ViewTextField: View {
    var width: CGFloat
    var hintText: String
    @State private var inputText = ""

    var textFieldBorder: some View {
            RoundedRectangle(cornerRadius: 20)
            .fill(Color.white)
            .stroke(LinearGradient(gradient: Gradient(colors: [.colorLofiPink, .colorLofiBlue]), startPoint: .bottom, endPoint: .top), lineWidth: 3.5)
            .opacity(0.95)
                .frame(width: width, height: 50)
        }
    
    var body: some View {
        textFieldBorder
            .overlay {
                TextField(hintText , text: $inputText)
                    .padding()
            }
            .padding(.horizontal)
            .padding(.top, 8)
    }
}

#Preview {
    ViewTextField(width: 350, hintText:  "Input your name")
}

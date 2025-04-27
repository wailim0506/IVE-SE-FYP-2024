//
//  ViewCreatorWrapper.swift
//  fyp2024
//
//  Created to add a back button to ViewCreator
//

import SwiftUI

// This view wraps the original ViewCreator and adds a back button
struct ViewCreatorWrapper: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ZStack(alignment: .topLeading) {
            // Original ViewCreator view
            ViewCreator()
            
            // Back button
            Button(action: {
                dismiss() // This dismisses the modal and returns to home
            }) {
                HStack {
                    Image(systemName: "chevron.left")
                    Text("Back")
                }
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(.gray)
                .padding(.horizontal, 16)
                .padding(.vertical, 10)
                .background(
                    Capsule()
                        .fill(
                            .white
//                            LinearGradient(
//                                gradient: Gradient(colors: [.colorLofiPink, .colorLofiBlue]),
//                                startPoint: .leading,
//                                endPoint: .trailing
//                            )
                        )
                )
                .shadow(color: Color.black.opacity(0.2), radius: 4, x: 0, y: 2)
            }
            .padding(.leading, 20)
            .padding(.top, 60) // Adjust based on safe area
        }
        .edgesIgnoringSafeArea(.all) // Make the content fill the entire screen
    }
}

//
//  viewARNavigationWrapper.swift
//  fyp2024
//
//  Created by Delta Lamda on 5/5/2025.
//

import SwiftUI


struct ViewARNavigationWrapper: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        ZStack(alignment: .topLeading) {
            // Original ViewCreator view
            arNavigationView()
            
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
                            LinearGradient(
                                gradient: Gradient(colors: [.colorLofiPink, .colorLofiBlue]),
                                startPoint: .leading,
                                endPoint: .trailing
                            )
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

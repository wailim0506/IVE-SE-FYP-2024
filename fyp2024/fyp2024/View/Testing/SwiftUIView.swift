//
//  SwiftUIView.swift
//  fyp2024
//
//  Created by Delta Lamda on 15/1/2025.
//

import SwiftUI

struct SwiftUIView: View {
    var color: Color
    
    var body: some View {
        
        color.navigationTitle(color.description)
        
    }
}

#Preview {
    SwiftUIView(color: .red)
}

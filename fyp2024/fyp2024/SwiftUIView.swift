//
//  SwiftUIView.swift
//  fyp2024
//
//  Created by Delta Lamda on 17/12/2024.
//

import SwiftUI

struct SwiftUIView: View {
    var body: some View {
        Image("NeonLight")
            .clipShape(Circle())
            .overlay{
                Circle().stroke(.gray, lineWidth: 6)
            }
    }
}

#Preview {
    SwiftUIView()
}

//
//  Help.swift
//  fyp2024
//
//  Created by Delta Lamda on 19/12/2024.
//

import SwiftUI

struct btnHelp: View {
    var body: some View {
            Image(systemName: "questionmark.circle")
                .foregroundStyle(LinearGradient(gradient: Gradient(colors: [.colorLofiPink, .colorLofiBlue]), startPoint: .top, endPoint: .bottom))
                .font(Font.system(size: 50))
                .frame(alignment: .center)
    }
}

#Preview {
    btnHelp()
}

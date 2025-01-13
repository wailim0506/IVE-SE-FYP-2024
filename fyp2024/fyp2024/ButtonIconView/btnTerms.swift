//
//  btnTerms.swift
//  fyp2024
//
//  Created by Delta Lamda on 19/12/2024.
//

import SwiftUI

struct btnTerms: View {
    var body: some View {
        Image(systemName: "book.closed.circle")
            .foregroundStyle(LinearGradient(gradient: Gradient(colors: [.colorLofiPink, .colorLofiBlue]), startPoint: .top, endPoint: .bottom))
            .font(Font.system(size: 55))
            .frame(alignment: .center)
    }
}

#Preview {
    btnTerms()
}

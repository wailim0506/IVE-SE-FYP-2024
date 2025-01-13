//
//  btnSetting.swift
//  fyp2024
//
//  Created by Delta Lamda on 19/12/2024.
//

import SwiftUI

struct btnSetting: View {
    var body: some View {
        Image(systemName: "gear")
            .foregroundStyle(LinearGradient(gradient: Gradient(colors: [.colorLofiPink, .colorLofiBlue]), startPoint: .top, endPoint: .bottom))
            .font(Font.system(size: 50))
            .frame(alignment: .center)
    }
}

#Preview {
    btnSetting()
}

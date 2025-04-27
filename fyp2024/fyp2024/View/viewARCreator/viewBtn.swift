//
//  viewBtn.swift
//  GeospatialExample
//
//  Created by Delta Lamda on 5/4/2025.
//

import SwiftUI

struct operationBar: View {
    
    
    var tab_1 = ["1.circle", "2.circle", "3.circle"]
    var tab_2 = ["4.circle", "5.circle", "6.circle"]
    var tab_3 = ["7.circle", "8.circle", "9.circle"]
    
    @State var selected_lower_tab = 1 // Default to tab 1
    
    var body: some View {
        VStack {
            Spacer()
            
            // Scrollable row of buttons
            ScrollView(.horizontal, showsIndicators: true) {
                HStack {
                    // Dynamically show buttons based on the selected tab
                    if selected_lower_tab == 1 {
                        ForEach(tab_1, id: \.self) { item in
                            Image(systemName: item)
                                .font(.largeTitle)
                                .padding()
                        }
                    } else if selected_lower_tab == 2 {
                        ForEach(tab_2, id: \.self) { item in
                            Image(systemName: item)
                                .font(.largeTitle)
                                .padding()
                        }
                    } else if selected_lower_tab == 3 {
                        ForEach(tab_3, id: \.self) { item in
                            Image(systemName: item)
                                .font(.largeTitle)
                                .padding()
                        }
                    }
                }
                .padding(6)
            }
            .border(Color.blue, width: 0.3)
            .fixedSize(horizontal: false, vertical: true)
            
            // Buttons to switch tabs
            HStack {
                Button {
                    selected_lower_tab = 1
                } label: {
                    Text("OIIAI")
                        .foregroundStyle(Color.red)
                }
                Button {
                    selected_lower_tab = 2
                } label: {
                    Text("IIIAI")
                }
                Button {
                    selected_lower_tab = 3
                } label: {
                    Text("OIIAI")
                }
            }
            .border(Color.gray, width: 0.5)
        }
    }
}
struct viewOperationBtn: View {
    var image : String
    var size : CGFloat
    var description : String
    
    var body: some View {
        
        VStack(alignment: .center, spacing: 1) {
            Image(systemName: image)
                .foregroundStyle(.black)
                .font(Font.system(size: size))
                .frame(alignment: .center)
            
            
            Text(description)
                .font(.footnote)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.top, 1.0)
        }
        .padding(.horizontal, 7)
    }
}

#Preview {
    VStack {
        // Example of the reusable component with different text lengths
        operationBar()
        
    }
}

//
//  SwiftUIView1.swift
//  fyp2024
//
//  Created by Delta Lamda on 15/1/2025.
//

import SwiftUI

struct SwiftUIView1: View {
    var body: some View {
        NavigationStack {
//            NavigationLink("Mint") { SwiftUIView(color: .mint) }
//            NavigationLink("Pink") { SwiftUIView(color: .pink) }
//            NavigationLink("Teal") { SwiftUIView(color: .teal) }
//            List {
//                NavigationLink("Mint") { SwiftUIView(color: .mint) }
//                NavigationLink("Pink") { SwiftUIView(color: .pink) }
//                NavigationLink("Teal") { SwiftUIView(color: .teal) }
//            }
//            .navigationTitle("Colors")
            
                    NavigationView {
                        List {
                            Text("Chocolate")
                            Text("Vanilla")
                            Text("Strawberry")
                        }
                        .navigationBarTitle(Text("Today‘s Flavors"))
                        .navigationBarItems(leading:
                            HStack {
                                Button("Hours") {
                                    print("Hours tapped!")
                                }
                            }, trailing:
                            HStack {
                                Button("Favorites") {
                                    print("Favorites tapped!")
                                }


                                Button("Specials") {
                                    print("Specials tapped!")
                                }
                            }
                        )
                    }
            
            
        }
    }
}

#Preview {
    SwiftUIView1()
}

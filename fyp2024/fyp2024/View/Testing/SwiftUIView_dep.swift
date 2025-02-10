////
////  SwiftUIView1.swift
////  fyp2024
////
////  Created by Delta Lamda on 15/1/2025.
////
//
//import SwiftUI
//
//struct SwiftUIView1: View {
//    var body: some View {
//        NavigationStack {
//            List {
//                Text("Chocolate")
//                Text("Vanilla")
//                Text("Strawberry")
//            }
//            .navigationTitle("Today's Flavors")
//            .toolbar {
//                ToolbarItem(placement: .navigationBarLeading) {
//                    HStack {
//                        Button("Hours") {
//                            print("Hours tapped!")
//                        }
//                    }
//                }
//                ToolbarItem(placement: .navigationBarTrailing) {
//                    HStack {
//                        Button("Favorites") {
//                            print("Favorites tapped!")
//                        }
//                        Button("Specials") {
//                            print("Specials tapped!")
//                        }
//                    }
//                }
//            }
//        }
//    }
//}
//
//struct SwiftUIView1_Previews: PreviewProvider {
//    static var previews: some View {
//        SwiftUIView1()
//    }
//}

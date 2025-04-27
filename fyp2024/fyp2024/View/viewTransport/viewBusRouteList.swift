//
//  viewBusRouteList.swift
//  forTesting
//
//  Created by Delta Lamda on 19/3/2025.
//

import SwiftUI

struct viewBusRouteList: View {
    @State private var routeList: [route] = []
    @State private var error: Error?
    @State private var searchText = ""
    
    var filteredRoutes: [route] {
        if searchText.isEmpty {
            return routeList
        } else {
            return routeList.filter { $0.route.lowercased().contains(searchText.lowercased()) }
        }
    }
    
    var body: some View {
        VStack {
            HStack {// Search bar
                Image(systemName: "magnifyingglass")
                    .foregroundColor(.gray)
                
                TextField("Search route number", text: $searchText)
                    .padding(.vertical, 8)
                
                if !searchText.isEmpty {
                    Button(action: {
                        searchText = ""
                    }) {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundColor(.gray)
                    }
                }
            }
            .padding(.horizontal)
            .background(Color(.systemGray6))
            .cornerRadius(10)
            .padding()
            
            ScrollView (.vertical, showsIndicators: false) {
                VStack{
                    if let error = error {
                        Text("Error: \(error.localizedDescription)")
                    } else {
                        VStack {
                            ForEach(filteredRoutes) { item in
                                NavigationLink {
                                    ViewRouteBusStopList(route: item.route, bound: item.bound, serviceType: item.serviceType, dest: item.dest_en)//into the eta page
                                } label: {
                                    viewBusRoute(busnum: item.route, destination: item.dest_en )//API version
                                }
                            }
                        }
                    }
                }
                .task {
                    //local version
                    routeList = loadBusRoute()
                    
                    //API version
//                    controllerGetBusInfo.fetchRoute { result in
//                        switch result {
//                        case .success(let data):
//                            self.data = data
//                        case .failure(let error):
//                            self.error = error
//                        }
//                    }
                }
            }
        }
    }
}

struct viewBusRoute: View {
    var busnum:String
    var destination:String
    
    var body: some View {
        VStack {
            VStack (alignment: .leading){
                HStack {
                    HStack {
                        Text(busnum)
                            .bold()
                            .font(.title3)
                            .foregroundColor(Color.black)
                            .padding(.trailing)
                        
                        Image(systemName: "arrowtriangle.forward.fill")
                            .font(Font.system(size: 10))
                            .foregroundColor(Color.black)
                        
                        Text(destination)
                            .bold()
                            .font(.title3)
                            .foregroundColor(Color.black)
                    }
                    
                    Spacer()
                    
                    Image(systemName: "arrowshape.forward")
                        .font(Font.system(size: 20))
                        .foregroundColor(Color.black)
                    
                }
                
            }
            .padding()
        
        Rectangle()  //hr
            .foregroundStyle(Color.purple).opacity(0.1)
            .frame(width: 350, height: 3)
        }
    }
}

#Preview {
    viewBusRouteList()
}

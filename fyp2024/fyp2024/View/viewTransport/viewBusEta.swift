//
//  viewBusEta.swift
//  forTesting
//
//  Created by Delta Lamda on 19/3/2025.
//

import SwiftUI

struct viewBusEta: View {
    var no :String
    var busStop:String
    var route:String
    var serviceType:String
    var bound: String
    
    @State private var busStopData: busStop?
    @State private var error: Error?
    @State private var ETA: [eta] = []
    @State private var isExpanded = false
    @State private var minute: String = ""

    var body: some View {
        VStack {
            VStack (alignment: .leading){
                HStack {
                    HStack {
                        Text(no)
                            .bold()
                            .font(.title3)
                            .foregroundColor(Color.black)
                            .padding(.trailing)
                        
                        Image(systemName: "arrowtriangle.forward.fill")
                            .font(Font.system(size: 10))
                            .foregroundColor(Color.black)
                            .padding(.horizontal, 2)
                        
                        Text(busStopData?.name_en ?? "Error")
                            .bold()
                            .font(.title3)
                            .foregroundColor(Color.black)
                            .padding(.horizontal)
                    }
                    Spacer()
                    Image(systemName: "triangleshape.fill")
                        .font(Font.system(size: 10))
                        .foregroundColor(Color.black)
                        .rotationEffect(.degrees(180))
                        .padding(.trailing)

                }
                
            }
            .padding()
            
            if isExpanded {
                VStack {
                    ForEach(ETA) { item in
                        if item.dir == bound
                        {
                            let minutes = calculateEtaInMin(item.eta) ?? -100
                                                   viewBusEtaItem(no: String(item.etaSeq), busStop: busStop, route: route, serviceType: serviceType, eta: "\(minutes)")
                        }
                    }
                    
                }
                .onAppear{
                    controllerGetBusInfo.fetchEta(stopID: busStop, route: route, serviceType: serviceType)
                    { result in
                        switch result {
                        case .success(let data):
                            self.ETA = data
                        case .failure(let error):
                            self.error = error
                        }
                    }
                }
            }
            
            Rectangle()  //hr
                .foregroundStyle(Color.purple).opacity(0.1)
                .frame(width: 350, height: 3)
        }
        .onTapGesture {
            withAnimation {
                isExpanded.toggle()
            }
        }
        .task {
            controllerGetBusInfo.fetchBusTopInfo(stopID: busStop) { result in
                switch result {
                case .success(let data):
                    self.busStopData = data
                case .failure(let error):
                    self.error = error
                }
            }
        }
    }
}

struct viewBusEtaItem: View {
    var no :String
    var busStop:String
    var route:String
    var serviceType:String
    var eta: String
    
    var body: some View {
        VStack (alignment: .leading){
            HStack {
                HStack {
                    Text(no)
                        .font(.footnote)
                        .foregroundColor(Color.black)
                        .padding(.leading, 30)
                    Spacer()
                    
                    Text(eta)
                        .font(.title3)
                        .foregroundColor(Color.black)
                        .frame(alignment: .leading)
                        .padding(.leading, 100)

                    Text("min")
                        .font(.title3)
                        .foregroundColor(Color.black)
                        .padding(.trailing, 5)
                        .frame(alignment: .trailing)
                }
                
                Spacer()
            }
            
        }
        .padding(.horizontal)
    }
}

#Preview {
    viewBusEta(no: "1", busStop: "18492910339410B1", route: "1", serviceType: "1", bound: "I")
}

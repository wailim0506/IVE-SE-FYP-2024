//
//  viewMtrEta.swift
//  forTesting
//
//  Created by Delta Lamda on 22/3/2025.
//

import SwiftUI

struct viewMtrEta: View {
    @State private var stations: [String: Station] = [:]
    @State private var lines: [String: Line] = [:]
    @State private var selectedLanguage: String = "en"
    @State private var selectedStationKey: String = ""
    @State private var selectedLineKey: String = ""
    
    @State private var mtrEtaData: MtrEtaData?
    @State private var error: Error?

    @State private var lineAbbr: [String] = ["AEL", "TCL", "SIL", "DRL", "TML", "TKL", "EAL", "TWL", "ISL", "KTL"]
    @State private var lineStations: [String: [String]] = [
        "AEL": ["HOK", "KOW", "TSY", "AIR", "AWE"],
        "TCL": ["HOK", "KOW", "OLY", "NAC", "LAK", "TSY", "SUN", "TUC"],
        "SIL": ["ADM", "OCP", "WCH", "LET", "SOH"],
        "DRL": ["SUN", "DIS"],
        "TML": ["WKS", "MOS", "HEO", "TSH", "SHM", "CIO", "STW", "CKT", "TAW", "HIK", "DIH", "KAT", "SUW", "TKW", "HOM", "HUH", "ETS", "AUS", "NAC", "MEF", "TWW", "KSR", "YUL", "LOP", "TIS", "SIH", "TUM"],
        "TKL": ["POA", "HAH", "LHP", "TKO", "TIK", "YAT", "QUB", "NOP"],
        "EAL": ["ADM", "EXC", "HUH", "MKK", "KOT", "TAW", "SHT", "FOT", "RAC", "UNI", "TAP", "TWO", "FAN", "SHS", "LOW", "LMC"],
        "TWL": ["KWH", "TWH", "TSW", "CEN", "ADM", "TST", "JOR", "YMT", "MOK", "PRE", "SSP", "CSW", "LCK", "MEF", "LAK", "KWF", "KWH", "TWH", "TSW"],
        "ISL": ["KET", "HKU", "SYP", "SHW", "CEN", "ADM", "WAC", "CAB", "TIH", "FOH", "NOP", "QUB", "TAK", "SWH", "SKW", "HFC", "CHW"],
        "KTL": ["WHA", "HOM", "YMT", "MOK", "PRE", "SKM", "KOT", "LOF", "WTS", "DIH", "CHH", "KOB", "NTK", "KWT", "LAT", "YAT", "TIK"]
    ]
    
    // Computed property to get stations for the selected line
    var stationsForSelectedLine: [String] {
        if selectedLineKey.isEmpty {
            return []
        }
        return lineStations[selectedLineKey] ?? []
    }
    
    var body: some View {
        VStack {
//            Picker("Language", selection: $selectedLanguage) {
//                Text("English").tag("en")
//                Text("Traditional Chinese").tag("tc")
//                Text("Simplified Chinese").tag("sc")
//            }
//            .pickerStyle(SegmentedPickerStyle())
//            .padding()
            
            // Line selection
            VStack {
                HStack {
                    Text("Select Line")
                        .font(.headline)
                    Spacer()
                    Picker("", selection: $selectedLineKey) {
                        Text("Choose a line").tag("")
                        ForEach(lineAbbr.sorted(), id: \.self) { key in
                            if let line = lines[key] {
                                Text("\(key) - \(getLineName(line: line))").tag(key)
                            }
                        }
                    }
                    .pickerStyle(MenuPickerStyle())
                    .onChange(of: selectedLineKey) { newValue in
                        selectedStationKey = ""// Reset station selection when line changes
                    }
                }
                .padding()
            }

            if !selectedLineKey.isEmpty {// Station selection (only shows stations for the selected line)
                VStack {
                    HStack {
                        Text("Select Station")
                            .font(.headline)
                        Spacer()
                        Picker("", selection: $selectedStationKey) {
                            Text("Choose a station").tag("")
                            ForEach(stationsForSelectedLine, id: \.self) { stationKey in
                                if let station = stations[stationKey] {
                                    Text("\(stationKey) - \(getStationName(station: station))").tag(stationKey)
                                    
                                }
                                
                            }
                            .onChange(of:selectedStationKey) { newValue in
//                                print(selectedStationKey)
                            }
                        }
                        .pickerStyle(MenuPickerStyle())
                    }
                    .padding()
                }
            }
            
//            if selectedLineKey != "", let line = lines[selectedLineKey] {// Line details
//                VStack(alignment: .leading) {
//                    Text("Line Key: \(selectedLineKey)")
//                    Text("Line ID: \(line.vid ?? "N/A")")
//                    Text("English Name: \(line.en_name)")
//                    Text("Traditional Chinese Name: \(line.zh_name)")
//                    Text("Simplified Chinese Name: \(line.zh_simplified ?? "N/A")")
//                }
//                .padding()
//                .background(Color(.systemGray6))
//                .cornerRadius(8)
//                .padding(.horizontal)
//            }
//            
//            if selectedStationKey != "", let station = stations[selectedStationKey] {// Station details
//                VStack(alignment: .leading) {
//                    Text("Station Key: \(selectedStationKey)")
//                    Text("Station ID: \(station.vid ?? "N/A")")
//                    Text("English Name: \(station.en_name)")
//                    Text("Traditional Chinese Name: \(station.zh_name)")
//                }
//                .padding()
//                .background(Color(.systemGray6))
//                .cornerRadius(8)
//                .padding(.horizontal)
//            }
        }
        .onAppear {
            self.stations = controllerGetTrain.getAllStations()
            self.lines = controllerGetTrain.getAllLines()
            
            // Set default line selection
            if let firstLine = lineAbbr.first {
                selectedLineKey = firstLine
            }
        }
        
        
        ScrollView{
            VStack {
                if selectedLineKey != "" && selectedStationKey != "" {
                    if let data = mtrEtaData { // Show UP direction if available
                        if !data.UP.isEmpty {
                            if let obj = data.DOWN.first, data.DOWN.count > 0 {
                                HStack {
                                    Text("Destination")
                                        .font(.headline)
                                    Spacer()
                                    Text(controllerGetTrain.getTrainDestName(abreName: obj.dest))
                                        .font(.headline)
                                }
                                .padding(.horizontal, 12)
                                .padding(.top, 5)
                            }
                            ForEach(data.UP) { item in
                                let minutes = controllerGetTrain.getETA(from: item.time) ?? -100
                                viewMtrEtaItem(seq: item.seq, platform: item.plat, eta: "\(minutes) min")
                            }
                        }
                        
                        // Show DOWN direction
                        if !data.DOWN.isEmpty {
                            if let obj = data.UP.first, data.UP.count > 0 {
                                HStack {
                                    Text("Destination")
                                        .font(.headline)
                                    Spacer()
                                    Text(controllerGetTrain.getTrainDestName(abreName: obj.dest))
                                        .font(.headline)
                                }
                                .padding(.horizontal, 12)
                                .padding(.top, 5)
                            }
                            ForEach(data.DOWN) { item in
                                let minutes = controllerGetTrain.getETA(from: item.time) ?? -100
                                viewMtrEtaItem(seq: item.seq, platform: item.plat, eta: "\(minutes) min")
                            }
                        }
                    } else {
                        // If data is still loading or not available
                        Text("Loading train schedule...")
                            .italic()
                            .foregroundColor(.gray)
                    }
                } else if let error = error {
                    Text("Error: \(error.localizedDescription)")
                } else {
                    Text("Select Line and Station")
                        .italic()
                        .foregroundColor(.gray)
                        .padding()
                }
            }
            .onChange(of: selectedStationKey) {
                if !selectedLineKey.isEmpty && !selectedStationKey.isEmpty {
                    controllerGetTrain.getTrainEta(line: selectedLineKey, sta: selectedStationKey) { result in
                        switch result {
                        case .success(let data):
                            self.mtrEtaData = data
                            print("Data received - UP: \(data.UP.count) items, DOWN: \(data.DOWN.count) items")
                            
                            if let obj = data.DOWN.first, data.DOWN.count > 0 {
                                print(controllerGetTrain.getTrainDestName(abreName: obj.dest))
                            } else {
                                print("No destination data found")
                            }
                        case .failure(let error):
                            self.error = error
                            print("Error fetching data: \(error.localizedDescription)")
                        }
                    }
                }
            }
        }
        
        
    }
    
    func getStationName(station: Station) -> String {//LANGUAGE CHANGING
        switch selectedLanguage {
        case "en":
            return station.en_name
        case "tc":
            return station.zh_name
        case "sc":
            return station.zh_name // Assuming zh_name is in Traditional Chinese
        default:
            return station.en_name
        }
    }
    
    func getLineName(line: Line) -> String {
        switch selectedLanguage {
        case "en":
            return line.en_name
        case "tc":
            return line.zh_name
        case "sc":
            return line.zh_simplified ?? line.zh_name
        default:
            return line.en_name
        }
    }
}

struct viewMtrEtaItem: View {
    var seq: String
    var platform: String
    var eta: String
    
    var body: some View {
        HStack {
            Text(seq)
                .font(.title3)
            Spacer()
            Text(platform)
                .font(.title3)
            Spacer()
            Text(eta)
                .font(.title3)
        }
        .padding()

    }
}

#Preview {
    viewMtrEta()
}

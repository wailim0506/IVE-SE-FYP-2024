//
//  SessionListView.swift
//  GeospatialExample
//
//  Created by stse2122 on 20/4/2025.
//

import SwiftUI
import Foundation
import struct GeospatialExample.SavedARSession

// View model for managing AR sessions
class ARSessionManager: ObservableObject {
    @Published var sessions: [SavedARSession] = []
    private let sessionsKey = "saved_ar_sessions"
    
    init() {
        loadSessions()
    }
    
    func loadSessions() {
        if let data = UserDefaults.standard.data(forKey: sessionsKey) {
            if let decoded = try? JSONDecoder().decode([SavedARSession].self, from: data) {
                self.sessions = decoded
            }
        }
    }
    
    func saveSessions() {
        if let encoded = try? JSONEncoder().encode(sessions) {
            UserDefaults.standard.set(encoded, forKey: sessionsKey)
        }
    }
    
    func addSession(name: String, description: String, anchorCount: Int) {
        let newSession = SavedARSession(
            name: name,
            dateCreated: Date(),
            description: description,
            anchorCount: anchorCount
        )
        sessions.append(newSession)
        saveSessions()
    }
    
    func deleteSession(at indexSet: IndexSet) {
        sessions.remove(atOffsets: indexSet)
        saveSessions()
    }
    
    func saveCurrentSessionKey(sessionId: UUID) {
        UserDefaults.standard.set(sessionId.uuidString, forKey: "current_session_id")
    }
    
    func getCurrentSessionKey() -> UUID? {
        if let idString = UserDefaults.standard.string(forKey: "current_session_id"),
           let uuid = UUID(uuidString: idString) {
            return uuid
        }
        return nil
    }
}

// View for the session saving dialog
struct SaveSessionView: View {
    @Binding var isPresented: Bool
    @State private var sessionName: String = ""
    @State private var sessionDescription: String = ""
    var anchorCount: Int
    var onSave: (String, String) -> Void
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Session Information")) {
                    TextField("Session Name", text: $sessionName)
                    TextField("Description (optional)", text: $sessionDescription)
                    Text("Anchors: \(anchorCount)")
                        .foregroundColor(.secondary)
                }
            }
            .navigationBarTitle("Save Session", displayMode: .inline)
            .navigationBarItems(
                leading: Button("Cancel") {
                    isPresented = false
                },
                trailing: Button("Save") {
                    onSave(sessionName, sessionDescription)
                    isPresented = false
                }
                .disabled(sessionName.isEmpty)
            )
        }
    }
}

// Main view for displaying the list of saved sessions
struct SessionListView: View {
    @ObservedObject var sessionManager = ARSessionManager()
    @ObservedObject var geospatialManager: GeospatialManager
    @Binding var isPresented: Bool
    
    var body: some View {
        NavigationView {
            List {
                ForEach(sessionManager.sessions) { session in
                    VStack(alignment: .leading, spacing: 4) {
                        Text(session.name)
                            .font(.headline)
                        Text("Created: \(formattedDate(session.dateCreated))")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        if !session.description.isEmpty {
                            Text(session.description)
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        Text("Anchors: \(session.anchorCount)")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .contentShape(Rectangle())
                    .onTapGesture {
                        loadSession(session)
                    }
                }
                .onDelete(perform: deleteSession)
            }
            .navigationBarTitle("Saved Sessions", displayMode: .inline)
            .navigationBarItems(
                leading: Button("Close") {
                    isPresented = false
                },
                trailing: Button("Refresh") {
                    sessionManager.loadSessions()
                }
            )
            .overlay(
                Group {
                    if sessionManager.sessions.isEmpty {
                        Text("No saved sessions")
                            .foregroundColor(.secondary)
                    }
                }
            )
        }
    }
    
    private func formattedDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }
    
    private func deleteSession(at offsets: IndexSet) {
        sessionManager.deleteSession(at: offsets)
    }
    
    private func loadSession(_ session: SavedARSession) {
        // Save the session ID to UserDefaults
        sessionManager.saveCurrentSessionKey(sessionId: session.id)
        
        // Trigger reload of saved anchors in GeospatialManager
        geospatialManager.loadSpecificSession(sessionId: session.id)
        
        // Close the view
        isPresented = false
    }
}

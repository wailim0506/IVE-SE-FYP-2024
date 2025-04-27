//
//  SharedModels.swift
//  GeospatialExample
//
//  Created  by Delta Lamda on 21/4/2025.
//

import Foundation

// Data model for a saved AR session
public struct SavedARSession: Identifiable, Codable {
    public var id = UUID()
    public var name: String
    public var dateCreated: Date
    public var description: String
    public var anchorCount: Int
    
    public enum CodingKeys: String, CodingKey {
        case id, name, dateCreated, description, anchorCount
    }
    
    public init(id: UUID = UUID(), name: String, dateCreated: Date, description: String, anchorCount: Int) {
        self.id = id
        self.name = name
        self.dateCreated = dateCreated
        self.description = description
        self.anchorCount = anchorCount
    }
}

//
//  model.swift
//  fyp2024
//
//  Created by Delta Lamda on 10/2/2025.
//

struct Model: Identifiable, Codable { // 3d model info, for download 3d model list
    var id: String
    var modelName: String
    var modelFileName: String
    var previewImgName: String
    var description: String

    enum CodingKeys: String, CodingKey {
        case id = "ModelID"
        case modelName = "ModelName"
        case modelFileName = "ModelFileNameForIos"
        case previewImgName = "PreviewImgName"
        case description = "description"
    }
}

//
//  Note.swift
//  Notes
//
//  Created by vikash kumar on 27/09/25.
//


import Foundation
import SwiftData

@Model
class Note {
    @Attribute(.unique) var id: UUID
    var title: String
    var descriptionText: String
    var photoData: [Data]  // Store image data here

    init(title: String, descriptionText: String, photoData: [Data]) {
        self.id = UUID()
        self.title = title
        self.descriptionText = descriptionText
        self.photoData = photoData
    }
}

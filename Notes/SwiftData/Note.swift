import Foundation
import SwiftData

@Model
class Note {
    @Attribute(.unique) var id: UUID
    var title: String
    var descriptionText: String
    var photoPaths: [String]  // Saved file paths

    init(title: String, descriptionText: String, photoPaths: [String]) {
        self.id = UUID()
        self.title = title
        self.descriptionText = descriptionText
        self.photoPaths = photoPaths
    }
}

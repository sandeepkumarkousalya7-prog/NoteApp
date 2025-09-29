//
//  AddNoteViewModel.swift
//  Notes
//
//  Created by vikash kumar on 29/09/25.
//


import Combine
import SwiftMessages
import UIKit
import SwiftData

class AddNoteViewModel: ObservableObject {
    
    @Published var title = ""
    @Published var description = ""
    @Published var images: [UIImage] = []
    private var context: ModelContext?
       
}

extension AddNoteViewModel {
    
    func setContext(_ context: ModelContext) {
        self.context = context
    }
    
    func showToastMessage(title: String, message: String, theme: Theme) {
        Task {
            await GlobalUtility.shared.showToast(title: title, message: message, theme: theme)
        }
    }
    
    func saveNote() -> Bool {
        
        guard !title.isEmpty, !description.isEmpty else {
            self.showToastMessage(title: "Warning", message: "Text fields cannot be empty", theme: .warning)
            return false
        }
        
        guard title.count >= 5 && title.count <= 100 else {
            self.showToastMessage(title: "Warning", message: "Title must be in between 5–100 characters", theme: .warning)
            return false
        }

        guard description.count >= 100 && description.count <= 1000 else {
            self.showToastMessage(title: "Warning", message: "Description must be in between 100–1000 characters", theme: .warning)
            return false
        }

        guard !images.isEmpty && images.count <= 10 else {
            self.showToastMessage(title: "Warning", message: "Must select an image and the max image selection limit is 10", theme: .warning)
            return false
        }

        let imageData = convertImagesToData()
        let note = Note(title: title, descriptionText: description, photoData: imageData)
        self.context?.insert(note)
        
        do {
            try self.context?.save()
            self.showToastMessage(title: "Success", message: "Note has been successfully listed", theme: .success)

            return true
        } catch {
            self.showToastMessage(title: "Error", message: error.localizedDescription, theme: .error)
            return false
        }
    }

    func convertImagesToData() -> [Data] {
        images.compactMap { $0.jpegData(compressionQuality: 0.8) }
    }


    func pickImages() {
        guard images.count < 10 else {
            self.showToastMessage(title: "Warning", message: "Already 10 images were selected", theme: .warning)
            return
        }
        
        ImagePickerManager.shared.pickPhotoFromGallery(limit: 10 - images.count) { [weak self] new in
            self?.images.append(contentsOf: new)
        }
    }

    func captureImage() {
        guard images.count < 10 else {
            self.showToastMessage(title: "Warning", message: "Already 10 images were selected", theme: .warning)
            return
        }
        
        ImagePickerManager.shared.pickPhotoFromCamera { [weak self] img in
            if let img = img, (self?.images.count ?? 0) < 10 {
                self?.images.append(img)
            }
        }
    }
}

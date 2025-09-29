//
//  AddNoteView.swift
//  Notes
//
//  Created by vikash kumar on 27/09/25.
//


import SwiftUI

struct AddNoteView: View {
    @Environment(\.presentationMode) var presentation
    @Environment(\.modelContext) var context

    @State private var title = ""
    @State private var description = ""
    @State private var images: [UIImage] = []
    @State private var errorMessage = ""

    var body: some View {
        ScrollView {
            VStack(spacing: 15) {
                TextField("Note Title", text: $title)
                    .textFieldStyle(.roundedBorder)

                TextEditor(text: $description)
                    .frame(height: 150)
                    .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.gray))

                HStack {
                    Button("Gallery") { pickImages() }
                    Button("Camera") { captureImage() }
                }

                ScrollView(.horizontal) {
                    HStack {
                        ForEach(images, id: \.self) { img in
                            Image(uiImage: img)
                                .resizable()
                                .frame(width: 100, height: 100)
                                .cornerRadius(8)
                        }
                    }
                }

                Button("Save Note") {
                    saveNote()
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(10)

                if !errorMessage.isEmpty {
                    Text(errorMessage).foregroundColor(.red)
                }
            }
            .padding()
        }
    }

    func saveNote() {
        guard title.count >= 5 && title.count <= 100 else {
            errorMessage = "Title must be 5–100 characters"
            return
        }

        guard description.count >= 100 && description.count <= 1000 else {
            errorMessage = "Description must be 100–1000 characters"
            return
        }

        let savedPaths = images.compactMap { saveImage($0) }
        let note = Note(title: title, descriptionText: description, photoPaths: savedPaths)
        context.insert(note)
        try? context.save()

        presentation.wrappedValue.dismiss()
    }

    func saveImage(_ image: UIImage) -> String? {
        guard let data = image.jpegData(compressionQuality: 0.8) else { return nil }
        let filename = UUID().uuidString + ".jpg"
        let url = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0].appendingPathComponent(filename)
        do {
            try data.write(to: url)
            return url.path
        } catch {
            return nil
        }
    }

    func pickImages() {
        ImagePickerManager.shared.pickPhotoFromGallery(limit: 10 - images.count) { new in
            images.append(contentsOf: new)
        }
    }

    func captureImage() {
        ImagePickerManager.shared.pickPhotoFromCamera { img in
            if let img = img, images.count < 10 {
                images.append(img)
            }
        }
    }
}

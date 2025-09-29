//
//  NoteDetailView.swift
//  Notes
//
//  Created by vikash kumar on 27/09/25.
//


import SwiftUI

struct NoteDetailView: View {
    
    let note: Note

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 10) {
                Text(note.title)
                    .font(.title)
                    .bold()

                Text(note.descriptionText)
                    .font(.body)

                ForEach(note.photoData, id: \.self) { data in
                    if let img = UIImage(data: data) {
                        Image(uiImage: img)
                            .resizable()
                            .scaledToFit()
                            .cornerRadius(10)
                            .padding(.bottom, 10)
                    }
                }

            }
            .padding()
        }
        .navigationTitle("Details")
        .background(Color(.app).opacity(0.2))
    }
}

#Preview {
    NoteDetailView(note: Note(title: "Title", descriptionText: "Description text", photoData: [UIImage(systemName: "star")?.pngData() ?? Data()]))
}

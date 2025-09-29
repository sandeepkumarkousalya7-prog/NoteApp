//
//  HomeView 2.swift
//  Notes
//
//  Created by vikash kumar on 27/09/25.
//


import SwiftUI
import SwiftData

struct HomeView: View {
    @Environment(\.modelContext) private var context
    @Query(sort: \Note.title) private var notes: [Note]

    var body: some View {
        NavigationView {
            List {
                ForEach(notes) { note in
                    NavigationLink(destination: NoteDetailView(note: note)) {
                        HStack {
                            if let first = note.photoPaths.first,
                               let img = UIImage(contentsOfFile: first) {
                                Image(uiImage: img)
                                    .resizable()
                                    .frame(width: 60, height: 60)
                                    .cornerRadius(8)
                            }
                            VStack(alignment: .leading) {
                                Text(note.title).bold()
                                Text(note.descriptionText.prefix(80) + "...")
                                    .font(.subheadline)
                                    .lineLimit(2)
                            }
                        }
                    }
                }
            }
            .navigationTitle("All Notes")
            .toolbar {
                NavigationLink("Add", destination: AddNoteView())
            }
        }
    }
}

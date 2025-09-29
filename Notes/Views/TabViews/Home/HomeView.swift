//
//  HomeView 2.swift
//  Notes
//
//  Created by vikash kumar on 27/09/25.
//


import SwiftUI
import SwiftData
import SwiftMessages

struct HomeView: View {
    
    @EnvironmentObject var nvrouter: NavRouter
    @EnvironmentObject var appRootManager: AppRootManager
    @Environment(\.modelContext) private var context
    @Query private var notes: [Note]

    var body: some View {
        NavigationView {
            List {
                if notes.isEmpty {
                    Text("No notes to display. Add one to populate this list.")
                        .font(.callout)
                        .frame(height: AppConstants.screenHeight * 0.75)
                } else {
                    ForEach(notes) { note in
                        noteRowView(note)
                    }
                    .onDelete(perform: deleteNotes)
                }
            }
            .navigationTitle("Note List")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Logout") {
                        let deleteNotes = NotesViewModel()
                        deleteNotes.setContext(context)
                        deleteNotes.deleteAll(notes: notes)
                        UserDefaultsManager.shared.deleteUser()
                        appRootManager.currentRoot = .Auth
                    }
                }
                
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Add Note") {
                        nvrouter.push(AnyScreen(AddNoteView()))
                    }
                }
            }
        }
        .toolbar(.hidden, for: .tabBar)
    }
}

//MARK: Views
extension HomeView {
    func noteRowView(_ note: Note) -> some View {
        HStack {
            
            if let firstData = note.photoData.first,
               let img = UIImage(data: firstData) {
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
        .onTapGesture {
            nvrouter.push(AnyScreen(NoteDetailView(note: note)))
        }
    }
}

//MARK: Delete operation for SwiftData
extension HomeView {
    
    // MARK: - Delete from Core Data
        private func deleteNotes(at offsets: IndexSet) {
            for index in offsets {
                let noteToDelete = notes[index]
                context.delete(noteToDelete)
            }

            do {
                try context.save()
            } catch {
                print("Error deleting note: \(error.localizedDescription)")
                // You might want to handle this more gracefully
                
            }
        }
}

#Preview {
    HomeView()
}

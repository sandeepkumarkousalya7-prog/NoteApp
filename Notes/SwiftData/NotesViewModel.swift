//
//  NotesViewModel.swift
//  Notes
//
//  Created by vikash kumar on 29/09/25.
//

import Combine
import SwiftData


class NotesViewModel: ObservableObject {
    private var context: ModelContext?
    
    func setContext(_ context: ModelContext) {
        self.context = context
    }
    
    func deleteAll(notes: [Note]) {
        guard let context else { return }

        for note in notes {
            context.delete(note)
        }

        do {
            try context.save()
        } catch {
            print("Error deleting all notes: \(error)")
        }
    }
}

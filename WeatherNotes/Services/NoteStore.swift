import Foundation
import Combine
import SwiftUI

// MARK: - NoteStoreProtocol

protocol NoteStoreProtocol: ObservableObject {
    var notes: [Note] { get }
    func addNote(_ note: Note)
    func updateNote(_ note: Note)
    func deleteNote(at offsets: IndexSet)
    func deleteNote(id: UUID)
}

// MARK: - NoteStore

final class NoteStore: NoteStoreProtocol {
    
    @Published private(set) var notes: [Note] = []
    
    private let storageKey = Config.notesStorageKey
    private let encoder = JSONEncoder()
    private let decoder = JSONDecoder()
    
    init() {
        loadNotes()
    }
    
    // MARK: - Public Methods
    
    func addNote(_ note: Note) {
        notes.insert(note, at: 0)
        saveNotes()
    }
    
    func updateNote(_ note: Note) {
        if let index = notes.firstIndex(where: { $0.id == note.id }) {
            notes[index] = note
            saveNotes()
        }
    }
    
    func deleteNote(at offsets: IndexSet) {
        notes.remove(atOffsets: offsets)
        saveNotes()
    }
    
    func deleteNote(id: UUID) {
        notes.removeAll { $0.id == id }
        saveNotes()
    }
    
    // MARK: - Private Methods
    
    private func saveNotes() {
        do {
            let data = try encoder.encode(notes)
            UserDefaults.standard.set(data, forKey: storageKey)
        } catch {
            print("NoteStore: Failed to save notes — \(error.localizedDescription)")
        }
    }
    
    private func loadNotes() {
        guard let data = UserDefaults.standard.data(forKey: storageKey) else { return }
        do {
            notes = try decoder.decode([Note].self, from: data)
        } catch {
            print("NoteStore: Failed to load notes — \(error.localizedDescription)")
            notes = []
        }
    }
}

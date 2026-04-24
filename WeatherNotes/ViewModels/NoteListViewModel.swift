import Foundation
import Combine

@MainActor
final class NoteListViewModel: ObservableObject {
    
    // MARK: - Published Properties
    
    @Published var notes: [Note] = []
    @Published var showingAddNote = false
    
    // MARK: - Private Properties
    
    private var noteStore: NoteStore
    private var cancellables = Set<AnyCancellable>()
    
    // MARK: - Init
    
    init(noteStore: NoteStore) {
        self.noteStore = noteStore
        bind(to: noteStore)
    }
    
    // MARK: - Public Methods
    
    /// Re-attaches to the environmentObject store after View injection
    func rebind(to store: NoteStore) {
        guard store !== noteStore else { return }
        noteStore = store
        cancellables.removeAll()
        bind(to: store)
    }
    
    func deleteNotes(at offsets: IndexSet) {
        noteStore.deleteNote(at: offsets)
    }
    
    // MARK: - Private Methods
    
    private func bind(to store: NoteStore) {
        store.$notes
            .receive(on: RunLoop.main)
            .assign(to: \.notes, on: self)
            .store(in: &cancellables)
    }
}

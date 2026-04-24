import Foundation
import SwiftUI
import Combine

@MainActor
final class AddNoteViewModel: ObservableObject {
    
    // MARK: - Published Properties
    
    @Published var noteText: String = ""
    @Published var isLoading: Bool = false
    @Published var error: AppError? = nil
    @Published var didSave: Bool = false
    
    var canSave: Bool {
        !noteText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && !isLoading
    }
    
    // MARK: - Private Properties
    
    private let noteStore: NoteStore
    private let weatherService: WeatherServiceProtocol
    
    // MARK: - Init
    
    init(
        noteStore: NoteStore,
        weatherService: WeatherServiceProtocol? = nil
    ) {
        self.noteStore = noteStore
        self.weatherService = weatherService ?? WeatherService()
    }
    
    // MARK: - Public Methods
    
    func saveNote() {
        let trimmed = noteText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        
        isLoading = true
        error = nil
        
        Task {
            let weather = await fetchWeatherSilently()
            let note = Note(text: trimmed, createdAt: Date(), weather: weather)
            noteStore.addNote(note)
            isLoading = false
            didSave = true
        }
    }
    
    // MARK: - Private Methods
    
    /// Fetches weather but doesn't fail if unavailable — note is saved regardless
    private func fetchWeatherSilently() async -> WeatherData? {
        do {
            return try await weatherService.fetchWeather(for: Config.defaultCity)
        } catch let appError as AppError {
            error = appError
            return nil
        } catch {
            self.error = .unknown(error.localizedDescription)
            return nil
        }
    }
}

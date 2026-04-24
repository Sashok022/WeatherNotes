import Foundation
import Combine

@MainActor
final class NoteDetailViewModel: ObservableObject {
    
    // MARK: - Published Properties
    
    @Published var note: Note
    @Published var isRefreshing: Bool = false
    @Published var error: AppError? = nil
    
    var hasWeather: Bool { note.weather != nil }
    
    // MARK: - Private Properties
    
    private let noteStore: NoteStore
    private let weatherService: WeatherServiceProtocol
    
    // MARK: - Init
    
    init(
        note: Note,
        noteStore: NoteStore,
        weatherService: WeatherServiceProtocol? = nil
    ) {
        self.note = note
        self.noteStore = noteStore
        self.weatherService = weatherService ?? WeatherService()
    }
    
    // MARK: - Public Methods
    
    func refreshWeather() {
        isRefreshing = true
        error = nil
        
        Task {
            do {
                let weather = try await weatherService.fetchWeather(for: Config.defaultCity)
                note.weather = weather
                noteStore.updateNote(note)
            } catch let appError as AppError {
                error = appError
            } catch {
                self.error = .unknown(error.localizedDescription)
            }
            isRefreshing = false
        }
    }
}

import Foundation

enum Config {
    /// Replace with your OpenWeather API key from https://openweathermap.org/api
    static let weatherAPIKey = "f5b0d05ed13f0b9feac3e4cc13bdb6bc"
    
    /// Default city for weather lookup
    static let defaultCity = "Kyiv"
    
    /// Base URL for OpenWeather current weather API
    static let weatherBaseURL = "https://api.openweathermap.org/data/2.5/weather"
    
    /// UserDefaults key for storing notes
    static let notesStorageKey = "weathernotes.notes"
}

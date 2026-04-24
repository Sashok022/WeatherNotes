import Foundation

enum AppError: LocalizedError, Equatable {
    case networkUnavailable
    case invalidResponse
    case decodingFailed
    case apiKeyMissing
    case unknown(String)
    
    var errorDescription: String? {
        switch self {
        case .networkUnavailable:
            return "No internet connection. Please check your network settings."
        case .invalidResponse:
            return "Received an invalid response from the weather service."
        case .decodingFailed:
            return "Failed to parse weather data."
        case .apiKeyMissing:
            return "Weather API key is missing. Please add your OpenWeather API key."
        case .unknown(let message):
            return message
        }
    }
    
    var recoverySuggestion: String? {
        switch self {
        case .networkUnavailable:
            return "The note was saved without weather data. You can try refreshing later."
        case .apiKeyMissing:
            return "Open Config.swift and replace YOUR_API_KEY_HERE with your OpenWeather API key."
        default:
            return "The note was saved without weather data."
        }
    }
}

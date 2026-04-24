import Foundation

struct Note: Identifiable, Codable, Equatable {
    let id: UUID
    var text: String
    let createdAt: Date
    var weather: WeatherData?
    
    init(id: UUID = UUID(), text: String, createdAt: Date = Date(), weather: WeatherData? = nil) {
        self.id = id
        self.text = text
        self.createdAt = createdAt
        self.weather = weather
    }
}

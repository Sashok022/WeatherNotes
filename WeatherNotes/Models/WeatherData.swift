import Foundation

struct WeatherData: Codable, Equatable {
    let temperature: Double
    let feelsLike: Double
    let description: String
    let iconCode: String
    let cityName: String
    let humidity: Int
    let windSpeed: Double
    
    var iconURL: URL? {
        URL(string: "https://openweathermap.org/img/wn/\(iconCode)@2x.png")
    }
    
    var temperatureFormatted: String {
        let rounded = Int(temperature.rounded())
        return rounded > 0 ? "+\(rounded)°" : "\(rounded)°"
    }
    
    var feelsLikeFormatted: String {
        let rounded = Int(feelsLike.rounded())
        return rounded > 0 ? "+\(rounded)°" : "\(rounded)°"
    }
    
    var descriptionCapitalized: String {
        description.prefix(1).uppercased() + description.dropFirst()
    }
}

// MARK: - OpenWeather API Response Models

struct WeatherAPIResponse: Decodable {
    let name: String
    let main: MainWeather
    let weather: [WeatherCondition]
    let wind: Wind
    
    func toWeatherData() -> WeatherData {
        WeatherData(
            temperature: main.temp - 273.15,
            feelsLike: main.feelsLike - 273.15,
            description: weather.first?.description ?? "Unknown",
            iconCode: weather.first?.icon ?? "01d",
            cityName: name,
            humidity: main.humidity,
            windSpeed: wind.speed
        )
    }
}

struct MainWeather: Decodable {
    let temp: Double
    let feelsLike: Double
    let humidity: Int
    
    enum CodingKeys: String, CodingKey {
        case temp
        case feelsLike = "feels_like"
        case humidity
    }
}

struct WeatherCondition: Decodable {
    let description: String
    let icon: String
}

struct Wind: Decodable {
    let speed: Double
}

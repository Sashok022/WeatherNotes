import Foundation

// MARK: - WeatherServiceProtocol

protocol WeatherServiceProtocol {
    func fetchWeather(for city: String) async throws -> WeatherData
    func fetchWeather(latitude: Double, longitude: Double) async throws -> WeatherData
}

// MARK: - WeatherService

final class WeatherService: WeatherServiceProtocol {
    
    private let session: URLSession
    private let apiKey: String
    private let baseURL: String
    
    init(
        session: URLSession = .shared,
        apiKey: String = Config.weatherAPIKey,
        baseURL: String = Config.weatherBaseURL
    ) {
        self.session = session
        self.apiKey = apiKey
        self.baseURL = baseURL
    }
    
    // MARK: - Public Methods
    
    func fetchWeather(for city: String) async throws -> WeatherData {
        guard !apiKey.isEmpty && apiKey != "YOUR_API_KEY_HERE" else {
            throw AppError.apiKeyMissing
        }
        
        var components = URLComponents(string: baseURL)
        components?.queryItems = [
            URLQueryItem(name: "q", value: city),
            URLQueryItem(name: "appid", value: apiKey),
            URLQueryItem(name: "lang", value: "en")
        ]
        
        guard let url = components?.url else {
            throw AppError.invalidResponse
        }
        
        return try await performRequest(url: url)
    }
    
    func fetchWeather(latitude: Double, longitude: Double) async throws -> WeatherData {
        guard !apiKey.isEmpty && apiKey != "YOUR_API_KEY_HERE" else {
            throw AppError.apiKeyMissing
        }
        
        var components = URLComponents(string: baseURL)
        components?.queryItems = [
            URLQueryItem(name: "lat", value: String(latitude)),
            URLQueryItem(name: "lon", value: String(longitude)),
            URLQueryItem(name: "appid", value: apiKey),
            URLQueryItem(name: "lang", value: "en")
        ]
        
        guard let url = components?.url else {
            throw AppError.invalidResponse
        }
        
        return try await performRequest(url: url)
    }
    
    // MARK: - Private Methods
    
    private func performRequest(url: URL) async throws -> WeatherData {
        let data: Data
        let response: URLResponse
        
        do {
            (data, response) = try await session.data(from: url)
        } catch let urlError as URLError {
            switch urlError.code {
            case .notConnectedToInternet, .networkConnectionLost, .timedOut:
                throw AppError.networkUnavailable
            default:
                throw AppError.unknown(urlError.localizedDescription)
            }
        }
        
        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw AppError.invalidResponse
        }
        
        do {
            let apiResponse = try JSONDecoder().decode(WeatherAPIResponse.self, from: data)
            return apiResponse.toWeatherData()
        } catch {
            throw AppError.decodingFailed
        }
    }
}

import SwiftUI

/// Loads and displays a weather icon from the OpenWeather CDN.
/// Falls back to a system SF Symbol if the image can't be loaded.
struct WeatherIconView: View {
    
    let iconCode: String
    let size: CGFloat
    
    init(iconCode: String, size: CGFloat = 44) {
        self.iconCode = iconCode
        self.size = size
    }
    
    var body: some View {
        AsyncImage(url: iconURL) { phase in
            switch phase {
            case .empty:
                ProgressView()
                    .frame(width: size, height: size)
            case .success(let image):
                image
                    .resizable()
                    .scaledToFit()
                    .frame(width: size, height: size)
            case .failure:
                Image(systemName: sfSymbolFallback)
                    .resizable()
                    .scaledToFit()
                    .frame(width: size * 0.75, height: size * 0.75)
                    .foregroundStyle(.secondary)
            @unknown default:
                EmptyView()
            }
        }
    }
    
    private var iconURL: URL? {
        URL(string: "https://openweathermap.org/img/wn/\(iconCode)@2x.png")
    }
    
    /// Maps OpenWeather icon codes to SF Symbols as a fallback
    private var sfSymbolFallback: String {
        switch iconCode.prefix(2) {
        case "01": return "sun.max.fill"
        case "02": return "cloud.sun.fill"
        case "03", "04": return "cloud.fill"
        case "09": return "cloud.drizzle.fill"
        case "10": return "cloud.rain.fill"
        case "11": return "cloud.bolt.rain.fill"
        case "13": return "cloud.snow.fill"
        case "50": return "cloud.fog.fill"
        default:   return "cloud.fill"
        }
    }
}

#Preview {
    HStack(spacing: 16) {
        WeatherIconView(iconCode: "01d", size: 50)
        WeatherIconView(iconCode: "10d", size: 50)
        WeatherIconView(iconCode: "13n", size: 50)
    }
    .padding()
}

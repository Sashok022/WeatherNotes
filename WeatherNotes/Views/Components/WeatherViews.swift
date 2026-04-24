import SwiftUI

/// Compact weather display used in the note list row
struct WeatherBadgeView: View {
    
    let weather: WeatherData
    
    var body: some View {
        HStack(spacing: 4) {
            WeatherIconView(iconCode: weather.iconCode, size: 28)
            Text(weather.temperatureFormatted)
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundStyle(.primary)
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 4)
        .background(
            Capsule()
                .fill(Material.regularMaterial)
        )
    }
}

/// Full weather card used in detail screen
struct WeatherDetailCard: View {
    
    let weather: WeatherData
    
    var body: some View {
        VStack(spacing: 0) {
            // Header
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(weather.cityName)
                        .font(.headline)
                    Text(weather.descriptionCapitalized)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                Spacer()
                WeatherIconView(iconCode: weather.iconCode, size: 60)
            }
            .padding()
            
            Divider()
            
            // Stats grid
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 0) {
                WeatherStatCell(
                    icon: "thermometer.medium",
                    label: "Temperature",
                    value: weather.temperatureFormatted,
                    tint: .orange
                )
                WeatherStatCell(
                    icon: "thermometer.and.liquid.waves",
                    label: "Feels Like",
                    value: weather.feelsLikeFormatted,
                    tint: .blue
                )
                WeatherStatCell(
                    icon: "humidity.fill",
                    label: "Humidity",
                    value: "\(weather.humidity)%",
                    tint: .cyan
                )
                WeatherStatCell(
                    icon: "wind",
                    label: "Wind Speed",
                    value: String(format: "%.1f m/s", weather.windSpeed),
                    tint: .teal
                )
            }
        }
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(.secondarySystemGroupedBackground))
        )
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}

// MARK: - WeatherStatCell

private struct WeatherStatCell: View {
    
    let icon: String
    let label: String
    let value: String
    let tint: Color
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundStyle(tint)
                .frame(width: 28)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(label)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Text(value)
                    .font(.subheadline)
                    .fontWeight(.semibold)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
    }
}

#Preview {
    let sample = WeatherData(
        temperature: 18.5,
        feelsLike: 17.0,
        description: "clear sky",
        iconCode: "01d",
        cityName: "Kyiv",
        humidity: 62,
        windSpeed: 3.5
    )
    
    return VStack(spacing: 20) {
        WeatherBadgeView(weather: sample)
        WeatherDetailCard(weather: sample)
    }
    .padding()
    .background(Color(.systemGroupedBackground))
}

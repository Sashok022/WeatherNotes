import SwiftUI

struct NoteRowView: View {
    
    let note: Note
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            // Left: note icon
            ZStack {
                Circle()
                    .fill(Color.accentColor.opacity(0.12))
                    .frame(width: 42, height: 42)
                Image(systemName: "note.text")
                    .font(.system(size: 18, weight: .medium))
                    .foregroundStyle(Color.accentColor)
            }
            
            // Middle: text + timestamp
            VStack(alignment: .leading, spacing: 4) {
                Text(note.text)
                    .font(.body)
                    .fontWeight(.medium)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
                
                Text(note.createdAt.formattedDateTime)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            
            Spacer(minLength: 0)
            
            // Right: weather badge or placeholder
            if let weather = note.weather {
                WeatherBadgeView(weather: weather)
            } else {
                Image(systemName: "cloud.slash")
                    .font(.caption)
                    .foregroundStyle(.tertiary)
                    .padding(.top, 4)
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    let withWeather = Note(
        text: "Morning run in the park",
        weather: WeatherData(
            temperature: 12,
            feelsLike: 10,
            description: "clear sky",
            iconCode: "01d",
            cityName: "Kyiv",
            humidity: 65,
            windSpeed: 2.1
        )
    )
    let withoutWeather = Note(text: "Quick coffee break")
    
    return List {
        NoteRowView(note: withWeather)
        NoteRowView(note: withoutWeather)
    }
}

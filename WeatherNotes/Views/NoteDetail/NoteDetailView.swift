import SwiftUI

struct NoteDetailView: View {
    
    @StateObject private var viewModel: NoteDetailViewModel
    @Environment(\.dismiss) private var dismiss
    
    init(note: Note, noteStore: NoteStore) {
        _viewModel = StateObject(
            wrappedValue: NoteDetailViewModel(note: note, noteStore: noteStore)
        )
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                
                // Note text card
                VStack(alignment: .leading, spacing: 10) {
                    Label("Note", systemImage: "note.text")
                        .font(.caption)
                        .fontWeight(.medium)
                        .foregroundStyle(.secondary)
                        .textCase(.uppercase)
                    
                    Text(viewModel.note.text)
                        .font(.body)
                        .multilineTextAlignment(.leading)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color(.secondarySystemGroupedBackground))
                )
                
                // Date & Time card
                VStack(alignment: .leading, spacing: 10) {
                    Label("Saved", systemImage: "calendar")
                        .font(.caption)
                        .fontWeight(.medium)
                        .foregroundStyle(.secondary)
                        .textCase(.uppercase)
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text(viewModel.note.createdAt.formattedDate)
                            .font(.headline)
                        Text(viewModel.note.createdAt.formattedTime)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color(.secondarySystemGroupedBackground))
                )
                
                // Weather section
                VStack(alignment: .leading, spacing: 10) {
                    HStack {
                        Label("Weather", systemImage: "cloud.sun.fill")
                            .font(.caption)
                            .fontWeight(.medium)
                            .foregroundStyle(.secondary)
                            .textCase(.uppercase)
                        
                        Spacer()
                        
                        if !viewModel.hasWeather {
                            Button {
                                viewModel.refreshWeather()
                            } label: {
                                HStack(spacing: 4) {
                                    if viewModel.isRefreshing {
                                        ProgressView().scaleEffect(0.7)
                                    } else {
                                        Image(systemName: "arrow.clockwise")
                                    }
                                    Text("Fetch")
                                }
                                .font(.caption)
                                .fontWeight(.medium)
                            }
                            .disabled(viewModel.isRefreshing)
                        }
                    }
                    
                    if let weather = viewModel.note.weather {
                        WeatherDetailCard(weather: weather)
                    } else if viewModel.isRefreshing {
                        HStack {
                            Spacer()
                            VStack(spacing: 8) {
                                ProgressView()
                                Text("Fetching weather...")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                            Spacer()
                        }
                        .padding()
                    } else {
                        HStack {
                            Image(systemName: "cloud.slash")
                                .foregroundStyle(.tertiary)
                            Text("No weather data available")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                        .padding()
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color(.tertiarySystemGroupedBackground))
                        )
                    }
                }
                
                // Error banner
                if let error = viewModel.error {
                    ErrorBannerView(error: error) {
                        viewModel.error = nil
                    }
                    .transition(.move(edge: .top).combined(with: .opacity))
                }
            }
            .padding()
            .animation(.easeInOut, value: viewModel.note.weather != nil)
            .animation(.easeInOut, value: viewModel.error != nil)
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("Note Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        NoteDetailView(
            note: Note(
                text: "Morning run in the park with the dog",
                weather: WeatherData(
                    temperature: 14,
                    feelsLike: 12,
                    description: "few clouds",
                    iconCode: "02d",
                    cityName: "Kyiv",
                    humidity: 70,
                    windSpeed: 3.2
                )
            ),
            noteStore: NoteStore()
        )
    }
}

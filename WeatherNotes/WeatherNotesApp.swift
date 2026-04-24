import SwiftUI

@main
struct WeatherNotesApp: App {
    @AppStorage("hasSeenOnboarding") private var hasSeenOnboarding = false
    @AppStorage("themeMode") private var themeModeRawValue = ThemeMode.system.rawValue
    @StateObject private var noteStore = NoteStore()
    @State private var isShowingSplash = true

    private var selectedThemeMode: ThemeMode {
        ThemeMode(rawValue: themeModeRawValue) ?? .system
    }
    
    var body: some Scene {
        WindowGroup {
            Group {
                if isShowingSplash {
                    SplashView()
                        .task {
                            try? await Task.sleep(for: .seconds(1.2))
                            withAnimation(.easeOut(duration: 0.25)) {
                                isShowingSplash = false
                            }
                        }
                } else if hasSeenOnboarding {
                    NoteListView()
                        .environmentObject(noteStore)
                } else {
                    OnboardingView(hasSeenOnboarding: $hasSeenOnboarding)
                }
            }
            .preferredColorScheme(selectedThemeMode.colorScheme)
        }
    }
}

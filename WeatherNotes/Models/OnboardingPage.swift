import Foundation

struct OnboardingPage: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let systemImage: String

    static let `default`: [OnboardingPage] = [
        OnboardingPage(
            title: "Capture Moments",
            subtitle: "Write quick notes about your day in one tap.",
            systemImage: "square.and.pencil"
        ),
        OnboardingPage(
            title: "Weather Snapshot",
            subtitle: "Each note stores current weather in Kyiv automatically.",
            systemImage: "cloud.sun.fill"
        ),
        OnboardingPage(
            title: "Review Anytime",
            subtitle: "Open note details and refresh weather when needed.",
            systemImage: "list.bullet.rectangle"
        )
    ]
}

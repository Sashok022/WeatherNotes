import SwiftUI

struct SplashView: View {
    @State private var animateIcon = false

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color.accentColor.opacity(0.2), Color.accentColor.opacity(0.05)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 16) {
                Image(systemName: "cloud.sun.rain.fill")
                    .font(.system(size: 68))
                    .symbolRenderingMode(.palette)
                    .foregroundStyle(.orange, .blue)
                    .scaleEffect(animateIcon ? 1.0 : 0.85)
                    .opacity(animateIcon ? 1.0 : 0.7)

                Text("WeatherNotes")
                    .font(.largeTitle)
                    .fontWeight(.bold)

                Text("Notes with weather context")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
        .onAppear {
            withAnimation(.easeInOut(duration: 0.9).repeatForever(autoreverses: true)) {
                animateIcon = true
            }
        }
    }
}

#Preview {
    SplashView()
}

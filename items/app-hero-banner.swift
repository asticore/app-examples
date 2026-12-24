import SwiftUI

struct AppHeroBanner: View {
    var onExplore: () -> Void = {}

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("SPRING RELEASE")
                .font(.caption.weight(.bold))
                .foregroundStyle(.white.opacity(0.8))
            Text("Build native screens faster")
                .font(.title2.weight(.bold))
                .foregroundStyle(.white)
            Text("Kotlin & SwiftUI patterns ready to drop into your app.")
                .font(.subheadline)
                .foregroundStyle(.white.opacity(0.9))
            Button("Explore kit", action: onExplore)
                .buttonStyle(.borderedProminent)
                .tint(.white)
                .foregroundStyle(Color.accentColor)
                .padding(.top, 6)
        }
        .padding(22)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.accentColor, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
        .padding(16)
    }
}

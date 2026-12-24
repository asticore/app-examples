import SwiftUI

struct WelcomeOnboardingScreen: View {
    var onGetStarted: () -> Void = {}
    var onSignIn: () -> Void = {}

    var body: some View {
        VStack(spacing: 24) {
            Spacer()
            RoundedRectangle(cornerRadius: 36, style: .continuous)
                .fill(Color.accentColor.opacity(0.18))
                .frame(width: 160, height: 160)
            Text("Welcome aboard")
                .font(.largeTitle.weight(.bold))
            Text("Track projects, organize tasks, and collaborate seamlessly on mobile.")
                .font(.body)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            Spacer()
            VStack(spacing: 10) {
                Button(action: onGetStarted) {
                    Text("Get started").frame(maxWidth: .infinity).padding(.vertical, 8)
                }
                .buttonStyle(.borderedProminent)
                Button("I already have an account", action: onSignIn)
            }
        }
        .padding(24)
    }
}

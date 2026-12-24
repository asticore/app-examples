import SwiftUI

struct ProfileSettingsScreen: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                VStack(spacing: 6) {
                    Circle().fill(Color.accentColor).frame(width: 72, height: 72)
                    Text("Alex Rivera").font(.title3.weight(.bold))
                    Text("alex@example.com").font(.subheadline).foregroundStyle(.secondary)
                }
                .padding(.vertical, 20)
                AppSettingsGroup()
            }
            .navigationTitle("Profile")
        }
    }
}

import SwiftUI

struct ScrOnbPushPrimerView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("PERMISSIONS")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Notification & Biometric Primer Screen")
                    .font(.title2.bold())

                Text("Clean value-first onboarding screen explaining push alerts and Face ID.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Stay in the Loop")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("Zero Marketing Spam")
                        .font(.title3.bold())
                HStack {
                    Text("Security").foregroundStyle(.secondary)
                    Spacer()
                    Text("Face ID / Biometrics").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Control").foregroundStyle(.secondary)
                    Spacer()
                    Text("Mute Anytime").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Enable Notifications")
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                }
                .buttonStyle(.borderedProminent)
            }
            .padding(16)
        }
    }
}

import SwiftUI

struct SecListNotificationPrefsView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("PREFERENCES")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Toggleable Notification Preference Rows")
                    .font(.title2.bold())

                Text("Grouped settings switches for Push, Email Digest, and Quiet Hours.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Push & Alerts")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("3 Channels")
                        .font(.title3.bold())
                HStack {
                    Text("Critical P1").foregroundStyle(.secondary)
                    Spacer()
                    Text("Always On").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Quiet Hours").foregroundStyle(.secondary)
                    Spacer()
                    Text("22:00–07:00").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Save Settings")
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

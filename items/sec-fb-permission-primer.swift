import SwiftUI

struct SecFbPermissionPrimerView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("PERMISSION")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Pre-Prompt Location / Notification Primer")
                    .font(.title2.bold())

                Text("Friendly value-first explanation modal before OS permission dialog.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Enable Alerts")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("Live Delivery")
                        .font(.title3.bold())
                HStack {
                    Text("Privacy").foregroundStyle(.secondary)
                    Spacer()
                    Text("Order updates only").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Skip").foregroundStyle(.secondary)
                    Spacer()
                    Text("Not Now").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Allow Alerts")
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

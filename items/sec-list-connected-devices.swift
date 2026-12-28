import SwiftUI

struct SecListConnectedDevicesView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("SESSIONS")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Active Signed-In Devices Security List")
                    .font(.title2.bold())

                Text("Account security list showing OS, city, last active, and Sign Out button.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Trusted Devices")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("2 Active")
                        .font(.title3.bold())
                HStack {
                    Text("MacBook Pro").foregroundStyle(.secondary)
                    Spacer()
                    Text("Seattle · Now").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("iPhone 16 Pro").foregroundStyle(.secondary)
                    Spacer()
                    Text("Biometric ✓").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Revoke Others")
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

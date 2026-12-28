import SwiftUI

struct ScrProfSecurityCenterView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("SECURITY")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Account Security & Passkeys Screen")
                    .font(.title2.bold())

                Text("Manage Passkeys, FIDO2 YubiKeys, active sessions, and 2FA backup codes.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Posture Score")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("100 / 100 Strong")
                        .font(.title3.bold())
                HStack {
                    Text("Sessions").foregroundStyle(.secondary)
                    Spacer()
                    Text("2 Trusted Devices").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Backup Codes").foregroundStyle(.secondary)
                    Spacer()
                    Text("Saved ✓").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Add Passkey")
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

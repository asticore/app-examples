import SwiftUI

struct SecFormPasswordStrengthView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("PASSWORD")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("New Password + Live Strength Meter")
                    .font(.title2.bold())

                Text("Account security form displaying 4-rule complexity checklist.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Strength")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("Strong (16 chars)")
                        .font(.title3.bold())
                HStack {
                    Text("Passkey Alt").foregroundStyle(.secondary)
                    Spacer()
                    Text("Recommended ✓").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Min Length").foregroundStyle(.secondary)
                    Spacer()
                    Text("12+ Chars").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Update Password")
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

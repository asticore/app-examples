import SwiftUI

struct SecSheetBiometricConfirmView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("BIOMETRIC")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Biometric Transfer Approval Sheet")
                    .font(.title2.bold())

                Text("High-assurance Face ID / Fingerprint confirmation sheet before wire transfer.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Confirm Wire")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("$2,500.00 → Elena")
                        .font(.title3.bold())
                HStack {
                    Text("Fee").foregroundStyle(.secondary)
                    Spacer()
                    Text("$0.00 ACH").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Arrival").foregroundStyle(.secondary)
                    Spacer()
                    Text("Instant").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Confirm w/ Biometric")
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

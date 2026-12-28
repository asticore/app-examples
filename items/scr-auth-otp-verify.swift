import SwiftUI

struct ScrAuthOtpVerifyView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("2FA VERIFY")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("6-Digit 2FA Verification Screen")
                    .font(.title2.bold())

                Text("Focused OTP verification screen with paste support and 30s resend timer.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Check Your Inbox")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("Sent to a***@co.io")
                        .font(.title3.bold())
                HStack {
                    Text("Resend").foregroundStyle(.secondary)
                    Spacer()
                    Text("Available in 28s").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Trust").foregroundStyle(.secondary)
                    Spacer()
                    Text("Remember 30d").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Confirm 6-Digit Code")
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

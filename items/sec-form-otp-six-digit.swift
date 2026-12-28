import SwiftUI

struct SecFormOtpSixDigitView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("2FA CODE")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("6-Digit Verification OTP Input Row")
                    .font(.title2.bold())

                Text("Auto-focus segmented 6-box code entry with countdown resend timer.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Verify Email")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("849 - 201")
                        .font(.title3.bold())
                HStack {
                    Text("Expires").foregroundStyle(.secondary)
                    Spacer()
                    Text("09:42 Left").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Method").foregroundStyle(.secondary)
                    Spacer()
                    Text("Authenticator / Email").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Verify Code")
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

import SwiftUI

struct ScrAuthForgotPasswordView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("RECOVERY")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Reset Password & Recovery Screen")
                    .font(.title2.bold())

                Text("Calm password reset flow confirming check-your-inbox state.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Reset Access")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("Encrypted Link")
                        .font(.title3.bold())
                HStack {
                    Text("Expiry").foregroundStyle(.secondary)
                    Spacer()
                    Text("15 Minutes").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Support").foregroundStyle(.secondary)
                    Spacer()
                    Text("Need 2FA Help?").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Send Reset Link")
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

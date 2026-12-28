import SwiftUI

struct ScrAuthPasskeySigninView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("PASSWORDLESS")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Passkey & Magic-Link Sign-In Screen")
                    .font(.title2.bold())

                Text("Modern passwordless login prioritizing biometrics with email magic-link fallback.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Sign In Faster")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("Face ID / Passkey")
                        .font(.title3.bold())
                HStack {
                    Text("Fallback").foregroundStyle(.secondary)
                    Spacer()
                    Text("Email Magic Link").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("SSO").foregroundStyle(.secondary)
                    Spacer()
                    Text("Okta / Google").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Continue With Passkey")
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

import SwiftUI

struct ScrAuthSsoDomainView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("SAML 2.0 SSO")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Enterprise Domain SSO Login Screen")
                    .font(.title2.bold())

                Text("Work-email lookup routing corporate users straight to Okta or Azure AD.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Enterprise Login")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("@company.com")
                        .font(.title3.bold())
                HStack {
                    Text("IdP").foregroundStyle(.secondary)
                    Spacer()
                    Text("Okta · Entra ID").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("SCIM").foregroundStyle(.secondary)
                    Spacer()
                    Text("Auto-Provisioned").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Continue With SSO")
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

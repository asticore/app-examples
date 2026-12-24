import SwiftUI

struct LoginScreen: View {
    @State private var email = ""
    @State private var password = ""
    var onLogin: () -> Void = {}
    var onForgot: () -> Void = {}

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Sign in").font(.largeTitle.weight(.bold))
            Text("Welcome back to your workspace.").foregroundStyle(.secondary)
            Spacer().frame(height: 12)
            TextField("Email address", text: $email)
                .padding(14)
                .background(.secondary.opacity(0.1), in: RoundedRectangle(cornerRadius: 12))
            SecureField("Password", text: $password)
                .padding(14)
                .background(.secondary.opacity(0.1), in: RoundedRectangle(cornerRadius: 12))
            Button("Forgot password?", action: onForgot).font(.subheadline)
            Button(action: onLogin) {
                Text("Continue").frame(maxWidth: .infinity).padding(.vertical, 8)
            }
            .buttonStyle(.borderedProminent)
            .padding(.top, 8)
        }
        .padding(24)
    }
}

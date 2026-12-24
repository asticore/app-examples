import SwiftUI

struct AppAuthForm: View {
    @State private var email = ""
    @State private var password = ""
    var onSubmit: (String, String) -> Void = { _, _ -> }

    var body: some View {
        VStack(spacing: 12) {
            TextField("Email", text: $email)
                .textContentType(.emailAddress)
                .autocapitalization(.none)
                .padding(12)
                .background(.secondary.opacity(0.1), in: RoundedRectangle(cornerRadius: 10))
            SecureField("Password", text: $password)
                .padding(12)
                .background(.secondary.opacity(0.1), in: RoundedRectangle(cornerRadius: 10))
            Button {
                onSubmit(email, password)
            } label: {
                Text("Sign in").frame(maxWidth: .infinity).padding(.vertical, 6)
            }
            .buttonStyle(.borderedProminent)
        }
        .padding(16)
    }
}

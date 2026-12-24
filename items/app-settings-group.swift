import SwiftUI

struct AppSettingsGroup: View {
    @State private var push = true
    @State private var digest = false
    @State private var biometrics = true

    var body: some View {
        Form {
            Section("Preferences") {
                Toggle("Push notifications", isOn: $push)
                Toggle("Weekly email digest", isOn: $digest)
                Toggle("Face ID unlock", isOn: $biometrics)
            }
        }
        .frame(height: 220)
    }
}

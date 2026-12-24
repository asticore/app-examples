import SwiftUI

struct AppTopBar: View {
    var title: String = "Account"
    var onBack: () -> Void = {}
    var onAction: () -> Void = {}

    var body: some View {
        HStack {
            Button(action: onBack) {
                Image(systemName: "chevron.left")
                    .font(.headline)
            }
            Spacer()
            Text(title)
                .font(.headline)
            Spacer()
            Button(action: onAction) {
                Image(systemName: "gearshape")
                    .font(.headline)
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(.bar)
    }
}

import SwiftUI

struct SecHeaderSearchAvatarView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("TOP BAR")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Collapsible Search App Top Bar")
                    .font(.title2.bold())

                Text("Top bar combining title, inline search trigger, and circular avatar.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Workspace")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("Active")
                        .font(.title3.bold())
                HStack {
                    Text("Filter").foregroundStyle(.secondary)
                    Spacer()
                    Text("All Projects").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Status").foregroundStyle(.secondary)
                    Spacer()
                    Text("Online Sync").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Open Search")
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

import SwiftUI

struct SecHeaderBackShareView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("NAVIGATION")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Detail Back Navigation + Share Action")
                    .font(.title2.bold())

                Text("Standard push-navigation header with back chevron, title, and share icon.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Detail")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("v3.8")
                        .font(.title3.bold())
                HStack {
                    Text("Route").foregroundStyle(.secondary)
                    Spacer()
                    Text("Stack Push").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Actions").foregroundStyle(.secondary)
                    Spacer()
                    Text("Share · Bookmark").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Share Item")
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

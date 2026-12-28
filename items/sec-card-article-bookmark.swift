import SwiftUI

struct SecCardArticleBookmarkView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("5 MIN READ")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Editorial Story Card With Save Toggle")
                    .font(.title2.bold())

                Text("Readable feed card with category tag, reading time, and bookmark icon.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Calm Software")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("Enterprise UX")
                        .font(.title3.bold())
                HStack {
                    Text("Author").foregroundStyle(.secondary)
                    Spacer()
                    Text("Clara Vance").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Saved").foregroundStyle(.secondary)
                    Spacer()
                    Text("In Queue").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Read Story")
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

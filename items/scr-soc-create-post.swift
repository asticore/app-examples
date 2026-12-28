import SwiftUI

struct ScrSocCreatePostView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("NEW POST")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Compose New Post & Tag Picker Screen")
                    .font(.title2.bold())

                Text("Clean mobile composer with title, Markdown preview, and channel tags.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Publishing To")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("#show-and-tell")
                        .font(.title3.bold())
                HStack {
                    Text("Drafts").foregroundStyle(.secondary)
                    Spacer()
                    Text("Auto-Saved").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Attach").foregroundStyle(.secondary)
                    Spacer()
                    Text("Code · Image").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Publish Post")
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

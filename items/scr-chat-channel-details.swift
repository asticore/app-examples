import SwiftUI

struct ScrChatChannelDetailsView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("CHANNEL INFO")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Channel Info, Shared Files & Members Screen")
                    .font(.title2.bold())

                Text("Group chat inspector listing pinned links, PDF files, and mute toggle.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("#ext-northstar")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("14 Members")
                        .font(.title3.bold())
                HStack {
                    Text("Pinned").foregroundStyle(.secondary)
                    Spacer()
                    Text("2 Runbooks · 1 Repo").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Files").foregroundStyle(.secondary)
                    Spacer()
                    Text("8 Shared PDFs").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Mute Notifications")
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

import SwiftUI

struct ScrChatInboxListView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("MESSAGES")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Conversations Inbox With Unread Badges")
                    .font(.title2.bold())

                Text("Messaging thread list with pinned chats, typing status, and search bar.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Active Threads")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("3 Unread")
                        .font(.title3.bold())
                HStack {
                    Text("Design Pod").foregroundStyle(.secondary)
                    Spacer()
                    Text("Hannah: Shared v4 specs").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Support #482").foregroundStyle(.secondary)
                    Spacer()
                    Text("Tomasz: Fixed ✓").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("New Message")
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

import SwiftUI

struct ScrChatConversationView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("LIVE CHAT")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("1:1 & Group Chat Bubble Thread Screen")
                    .font(.title2.bold())

                Text("Rich message thread with read receipts, attachment pill, and quick-reply bar.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Maya Sterling")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("Online · Replies < 5m")
                        .font(.title3.bold())
                HStack {
                    Text("Attachment").foregroundStyle(.secondary)
                    Spacer()
                    Text("architecture-v3.pdf").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Encryption").foregroundStyle(.secondary)
                    Spacer()
                    Text("TLS + E2E Ready").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Send Message")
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

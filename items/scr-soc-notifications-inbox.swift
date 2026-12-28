import SwiftUI

struct ScrSocNotificationsInboxView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("ACTIVITY")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Mentions, Likes & Activity Inbox Screen")
                    .font(.title2.bold())

                Text("Grouped notification feed separating @mentions, replies, and milestones.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Unread")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("5 Mentions")
                        .font(.title3.bold())
                HStack {
                    Text("@marcus_dba").foregroundStyle(.secondary)
                    Spacer()
                    Text("Tagged you 12m ago").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Karma").foregroundStyle(.secondary)
                    Spacer()
                    Text("+50 Accepted Answer").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Mark All Read")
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

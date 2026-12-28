import SwiftUI

struct ScrSocThreadDetailView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("DISCUSSION")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Discussion Thread & Nested Replies Screen")
                    .font(.title2.bold())

                Text("Focused forum post screen with upvote pill, author badge, and reply bar.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Thread #418")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("24 Upvotes · 9 Replies")
                        .font(.title3.bold())
                HStack {
                    Text("Channel").foregroundStyle(.secondary)
                    Spacer()
                    Text("#postgres-internals").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Status").foregroundStyle(.secondary)
                    Spacer()
                    Text("Solved ✓").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Post Reply")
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

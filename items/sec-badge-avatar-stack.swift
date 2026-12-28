import SwiftUI

struct SecBadgeAvatarStackView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("COLLABORATORS")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Overlapping Teammate Avatar Stack")
                    .font(.title2.bold())

                Text("Compact collaborator pile showing active workspace editors + count.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Active Now")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("8 Teammates")
                        .font(.title3.bold())
                HStack {
                    Text("Viewers").foregroundStyle(.secondary)
                    Spacer()
                    Text("Free Unlimited").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Editors").foregroundStyle(.secondary)
                    Spacer()
                    Text("10 Seats").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Invite More")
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

import SwiftUI

struct SecBadgeStatusPillsView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("STATUS PILLS")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Semantic Status & SLA Badges Row")
                    .font(.title2.bold())

                Text("Reusable status pills for Paid, Pending, Overdue, and Verified.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Variants")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("4 Semantic Tones")
                        .font(.title3.bold())
                HStack {
                    Text("Success").foregroundStyle(.secondary)
                    Spacer()
                    Text("Paid · Verified").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Warning").foregroundStyle(.secondary)
                    Spacer()
                    Text("Past Due · Retry").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Copy Tokens")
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

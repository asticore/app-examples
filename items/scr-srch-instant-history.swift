import SwiftUI

struct ScrSrchInstantHistoryView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("SEARCH")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Instant Search With Recent & Trending Tags")
                    .font(.title2.bold())

                Text("Zero-state search screen surfacing recent queries and popular category pills.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Recent Queries")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("4 Saved Searches")
                        .font(.title3.bold())
                HStack {
                    Text("Trending").foregroundStyle(.secondary)
                    Spacer()
                    Text("Merino · Pour-Over").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Scope").foregroundStyle(.secondary)
                    Spacer()
                    Text("All 1,900+ Items").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Clear History")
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

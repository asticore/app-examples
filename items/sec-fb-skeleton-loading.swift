import SwiftUI

struct SecFbSkeletonLoadingView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("LOADING")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Shimmer Loading Placeholder Card")
                    .font(.title2.bold())

                Text("Smooth skeleton placeholder geometry matching final feed card layout.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Fetching Data")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("Skeleton UI")
                        .font(.title3.bold())
                HStack {
                    Text("Latency").foregroundStyle(.secondary)
                    Spacer()
                    Text("~180ms").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Cache").foregroundStyle(.secondary)
                    Spacer()
                    Text("Stale-While-Reval").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Cancel")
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

import SwiftUI

struct SecStatsPortfolioSplitView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("ALLOCATION")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Asset Allocation Horizontal Bar")
                    .font(.title2.bold())

                Text("Finance breakdown contrasting equities, bonds, and high-yield cash.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Total Assets")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("$240,000")
                        .font(.title3.bold())
                HStack {
                    Text("Equities").foregroundStyle(.secondary)
                    Spacer()
                    Text("62% ($148.8k)").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Cash + T-Bills").foregroundStyle(.secondary)
                    Spacer()
                    Text("38% ($91.2k)").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Rebalance")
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

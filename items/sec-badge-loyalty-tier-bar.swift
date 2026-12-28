import SwiftUI

struct SecBadgeLoyaltyTierBarView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("LOYALTY")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Loyalty Tier Progress Pill & Meter")
                    .font(.title2.bold())

                Text("Compact tier badge + spend meter toward Platinum status.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Gold Tier")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("$418 / $500 YTD")
                        .font(.title3.bold())
                HStack {
                    Text("Multiplier").foregroundStyle(.secondary)
                    Spacer()
                    Text("2.0x Points").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Next").foregroundStyle(.secondary)
                    Spacer()
                    Text("Platinum Free Air").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("View Perks")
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

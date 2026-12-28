import SwiftUI

struct ScrFinCardControlsView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("CARD •••• 4821")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Physical & Virtual Card Controls Screen")
                    .font(.title2.bold())

                Text("Freeze card, reveal CVV, set monthly spend cap, and toggle international ATM.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Monthly Spend")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("$1,842 / $5,000")
                        .font(.title3.bold())
                HStack {
                    Text("Apple Pay").foregroundStyle(.secondary)
                    Spacer()
                    Text("Added ✓").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Travel Lock").foregroundStyle(.secondary)
                    Spacer()
                    Text("Unlocked Worldwide").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Adjust Spend Cap")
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

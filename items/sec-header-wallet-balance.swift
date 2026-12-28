import SwiftUI

struct SecHeaderWalletBalanceView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("FINTECH BAR")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Header With Live Balance Pill")
                    .font(.title2.bold())

                Text("Fintech top bar showing user greeting and quick balance pill.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Available")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("$14,820.50")
                        .font(.title3.bold())
                HStack {
                    Text("Currency").foregroundStyle(.secondary)
                    Spacer()
                    Text("USD · Checking").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Yield").foregroundStyle(.secondary)
                    Spacer()
                    Text("4.95% APY").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Add Funds")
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

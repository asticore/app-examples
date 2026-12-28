import SwiftUI

struct ScrFinWalletHomeView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("TREASURY")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Multi-Currency Wallet & Quick Actions Screen")
                    .font(.title2.bold())

                Text("Neobank home screen showing total balance, USD/EUR/GBP pills, and Send/Add.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Total Cash")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("$162,090.25")
                        .font(.title3.bold())
                HStack {
                    Text("USD Checking").foregroundStyle(.secondary)
                    Spacer()
                    Text("$84,210").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("4.95% Vault").foregroundStyle(.secondary)
                    Spacer()
                    Text("$77,880").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Send Transfer")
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

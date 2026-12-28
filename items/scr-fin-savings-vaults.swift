import SwiftUI

struct ScrFinSavingsVaultsView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("VAULTS")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("High-Yield Goals & Auto-Sweep Vaults Screen")
                    .font(.title2.bold())

                Text("Dedicated savings buckets (Taxes, Emergency, Lisbon) earning 4.95% APY.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("YTD Interest")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("+$2,814.90 Earned")
                        .font(.title3.bold())
                HStack {
                    Text("Tax Reserve").foregroundStyle(.secondary)
                    Spacer()
                    Text("$42,000 (100% Goal)").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Auto-Rule").foregroundStyle(.secondary)
                    Spacer()
                    Text("15% Every Payroll").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Create New Vault")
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

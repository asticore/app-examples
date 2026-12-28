import SwiftUI

struct SecListTxLedgerRowsView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("LEDGER")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Recent Bank Transactions List")
                    .font(.title2.bold())

                Text("Clean merchant rows with category icons, timestamps, and +/- amounts.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Recent Activity")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("3 Settled")
                        .font(.title3.bold())
                HStack {
                    Text("Northstar Payroll").foregroundStyle(.secondary)
                    Spacer()
                    Text("+$3,840.00").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("AWS EMEA").foregroundStyle(.secondary)
                    Spacer()
                    Text("-$142.19").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Export CSV")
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

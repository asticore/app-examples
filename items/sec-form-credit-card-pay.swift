import SwiftUI

struct SecFormCreditCardPayView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("PAYMENT")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Card & Express Pay Input Block")
                    .font(.title2.bold())

                Text("Payment sheet inputs with Apple Pay / Google Pay express button.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Total Due")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("$184.00")
                        .font(.title3.bold())
                HStack {
                    Text("Apple / Google Pay").foregroundStyle(.secondary)
                    Spacer()
                    Text("1-Tap Ready").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Security").foregroundStyle(.secondary)
                    Spacer()
                    Text("PCI Tokenized").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Pay $184.00")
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

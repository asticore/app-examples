import SwiftUI

struct SecFbSuccessConfettiView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("CONFIRMED")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Payment / Order Confirmed Success Hero")
                    .font(.title2.bold())

                Text("Reassuring checkmark badge + transaction reference + receipt action.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Order Paid")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("#ORD-90412")
                        .font(.title3.bold())
                HStack {
                    Text("Amount").foregroundStyle(.secondary)
                    Spacer()
                    Text("$184.00").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("ETA").foregroundStyle(.secondary)
                    Spacer()
                    Text("Wed May 22").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("View Receipt")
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

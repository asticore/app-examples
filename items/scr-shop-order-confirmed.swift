import SwiftUI

struct ScrShopOrderConfirmedView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("CONFIRMED ✓")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Post-Checkout Celebration & Track Screen")
                    .font(.title2.bold())

                Text("Confirmed order screen displaying order ID, delivery date, and Wallet receipt.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Thank You!")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("#ORD-90412")
                        .font(.title3.bold())
                HStack {
                    Text("Arrival").foregroundStyle(.secondary)
                    Spacer()
                    Text("Wed May 22").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Carrier").foregroundStyle(.secondary)
                    Spacer()
                    Text("UPS Ground").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Track Live Parcel")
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

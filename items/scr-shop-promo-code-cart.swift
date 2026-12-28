import SwiftUI

struct ScrShopPromoCodeCartView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("BAG (2 ITEMS)")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Bag With Promo Code & Shipping Meter")
                    .font(.title2.bold())

                Text("High-converting cart screen showing free-shipping progress bar and coupon input.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Subtotal")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("$184.00 (Free Ship ✓)")
                        .font(.title3.bold())
                HStack {
                    Text("Code Applied").foregroundStyle(.secondary)
                    Spacer()
                    Text("WELCOME15 (-$27.60)").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Express").foregroundStyle(.secondary)
                    Spacer()
                    Text("Apple / Google Pay").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Proceed to Checkout")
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

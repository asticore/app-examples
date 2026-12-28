import SwiftUI

struct ScrShopWishlistSavedView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("WISHLIST")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Saved Wishlist & Price-Drop Screen")
                    .font(.title2.bold())

                Text("Shopper saved items screen flagging markdown badges and 1-tap Move to Bag.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Saved Items")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("4 Pieces · 1 On Sale")
                        .font(.title3.bold())
                HStack {
                    Text("Price Drop").foregroundStyle(.secondary)
                    Spacer()
                    Text("Merino Shirt -20%").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Stock").foregroundStyle(.secondary)
                    Spacer()
                    Text("Low (4 Left)").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Move Sale Item to Bag")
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

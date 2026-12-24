import SwiftUI

struct ProductDetailScreen: View {
    var onAddToCart: () -> Void = {}

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(Color.secondary.opacity(0.18))
                .frame(height: 260)
            Text("Studio Headphones").font(.title2.weight(.bold))
            Text("★ 4.9 · 128 verified reviews").font(.subheadline).foregroundStyle(.secondary)
            Text("Balanced wireless sound with 36-hour battery life and adaptive noise cancellation.")
                .font(.body)
            Spacer()
            HStack {
                VStack(alignment: .leading) {
                    Text("Price").font(.caption).foregroundStyle(.secondary)
                    Text("$189.00").font(.title3.weight(.bold)).foregroundStyle(Color.accentColor)
                }
                Spacer()
                Button("Add to cart", action: onAddToCart)
                    .buttonStyle(.borderedProminent)
            }
            .padding(.top, 8)
        }
        .padding(16)
    }
}

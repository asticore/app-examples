import SwiftUI

struct AppProductCard: View {
    var title: String = "Studio Headphones"
    var price: String = "$189"
    var rating: String = "4.9"
    var onAdd: () -> Void = {}

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .fill(Color.secondary.opacity(0.18))
                .frame(height: 130)
            Text(title)
                .font(.headline)
            Text("★ \(rating) (128 reviews)")
                .font(.caption)
                .foregroundStyle(.secondary)
            HStack {
                Text(price)
                    .font(.title3.weight(.bold))
                    .foregroundStyle(Color.accentColor)
                Spacer()
                Button("Add", action: onAdd)
                    .buttonStyle(.borderedProminent)
                    .controlSize(.small)
            }
        }
        .padding(14)
        .background(.background, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
        .shadow(color: .black.opacity(0.08), radius: 8, y: 4)
        .padding(16)
    }
}

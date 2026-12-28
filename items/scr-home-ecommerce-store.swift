import SwiftUI

struct ScrHomeEcommerceStoreView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("STOREFRONT")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Retail Brand Storefront Home Screen")
                    .font(.title2.bold())

                Text("Visual shop home pairing seasonal hero, category chips, and 2-col grid.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Autumn Edit")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("New Arrivals")
                        .font(.title3.bold())
                HStack {
                    Text("Free Ship").foregroundStyle(.secondary)
                    Spacer()
                    Text("Orders > $75").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Member").foregroundStyle(.secondary)
                    Spacer()
                    Text("2x Points Active").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Shop Collection")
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

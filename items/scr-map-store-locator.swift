import SwiftUI

struct ScrMapStoreLocatorView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("STORES NEARBY")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Nearby Flagships & Pickup Inventory Screen")
                    .font(.title2.bold())

                Text("Map + list view checking live in-store stock before 2-hour pickup.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Ballard Flagship")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("0.8 mi · Open til 8")
                        .font(.title3.bold())
                HStack {
                    Text("Stock").foregroundStyle(.secondary)
                    Spacer()
                    Text("4 in Medium ✓").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Parking").foregroundStyle(.secondary)
                    Spacer()
                    Text("Validated Garage").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Reserve 2h Pickup")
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

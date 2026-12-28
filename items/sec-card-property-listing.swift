import SwiftUI

struct SecCardPropertyListingView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("JUST LISTED")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Real Estate Listing Thumbnail Card")
                    .font(.title2.bold())

                Text("Property preview tile showing price, bed/bath/sqft, and open-house pill.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("$985,000")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("3 Bd · 2.5 Ba")
                        .font(.title3.bold())
                HStack {
                    Text("Area").foregroundStyle(.secondary)
                    Spacer()
                    Text("Ballard · 2,140 sf").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Open").foregroundStyle(.secondary)
                    Spacer()
                    Text("Sat 1–4 PM").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Book Tour")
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

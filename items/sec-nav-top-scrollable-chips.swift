import SwiftUI

struct SecNavTopScrollableChipsView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("FILTER CHIPS")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Horizontal Scrollable Category Chips")
                    .font(.title2.bold())

                Text("Sticky filter chip strip for switching product or feed categories.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Selected")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("All · Trending")
                        .font(.title3.bold())
                HStack {
                    Text("Count").foregroundStyle(.secondary)
                    Spacer()
                    Text("8 Categories").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Mode").foregroundStyle(.secondary)
                    Spacer()
                    Text("Single Select").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Apply Chip")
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

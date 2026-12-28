import SwiftUI

struct SecSheetFilterSortView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("FILTER SHEET")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Filter & Sort Bottom Sheet")
                    .font(.title2.bold())

                Text("Draggable modal sheet for price range, in-stock toggle, and sort order.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Matching Items")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("42 Results")
                        .font(.title3.bold())
                HStack {
                    Text("Sort By").foregroundStyle(.secondary)
                    Spacer()
                    Text("Best Match").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("In Stock").foregroundStyle(.secondary)
                    Spacer()
                    Text("Enabled ✓").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Apply Filters")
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

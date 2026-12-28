import SwiftUI

struct ScrSrchMultiFilterResultsView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("RESULTS")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Multi-Filter Catalog Grid & Sort Screen")
                    .font(.title2.bold())

                Text("Results screen with active filter chips, item count, and 2-col product cards.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Active Filters")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("3 Applied (42 Hits)")
                        .font(.title3.bold())
                HStack {
                    Text("Price").foregroundStyle(.secondary)
                    Spacer()
                    Text("Under $150").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Availability").foregroundStyle(.secondary)
                    Spacer()
                    Text("In Stock Only ✓").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Reset All Filters")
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

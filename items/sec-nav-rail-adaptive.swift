import SwiftUI

struct SecNavRailAdaptiveView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("ADAPTIVE RAIL")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Tablet / Foldable Navigation Rail")
                    .font(.title2.bold())

                Text("Adaptive side navigation rail for large-screen Android & iPadOS layouts.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Breakpoint")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("600dp / iPad")
                        .font(.title3.bold())
                HStack {
                    Text("Items").foregroundStyle(.secondary)
                    Spacer()
                    Text("5 Primary").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Badge").foregroundStyle(.secondary)
                    Spacer()
                    Text("Inbox (4)").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Toggle Rail")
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

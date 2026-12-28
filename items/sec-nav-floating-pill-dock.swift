import SwiftUI

struct SecNavFloatingPillDockView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("DOCK")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Floating Glass Bottom Dock")
                    .font(.title2.bold())

                Text("Modern floating capsule tab bar with 4 icons and center primary action.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Active Tab")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("Explore")
                        .font(.title3.bold())
                HStack {
                    Text("Tabs").foregroundStyle(.secondary)
                    Spacer()
                    Text("Home · Search · Saved · You").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Style").foregroundStyle(.secondary)
                    Spacer()
                    Text("Blur Capsule").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Open Quick Add")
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

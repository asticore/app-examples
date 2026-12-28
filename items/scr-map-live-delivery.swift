import SwiftUI

struct ScrMapLiveDeliveryView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("LIVE TRACKING")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Live Courier Map & ETA Tracking Screen")
                    .font(.title2.bold())

                Text("Split map + bottom card tracking driver stop, vehicle plate, and porch photo.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Arriving In")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("9 Minutes Away")
                        .font(.title3.bold())
                HStack {
                    Text("Order").foregroundStyle(.secondary)
                    Spacer()
                    Text("#FD-8812 · Sealed").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Drop Note").foregroundStyle(.secondary)
                    Spacer()
                    Text("Blue Porch Bench").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Message Courier")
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

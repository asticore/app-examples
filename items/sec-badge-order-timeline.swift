import SwiftUI

struct SecBadgeOrderTimelineView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("TIMELINE")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("4-Stop Vertical Delivery Timeline")
                    .font(.title2.bold())

                Text("Connected vertical status dots showing Ordered, Packed, Shipped, Delivered.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Stage 3 of 4")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("Out for Delivery")
                        .font(.title3.bold())
                HStack {
                    Text("Carrier").foregroundStyle(.secondary)
                    Spacer()
                    Text("UPS Ground").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("ETA").foregroundStyle(.secondary)
                    Spacer()
                    Text("Today by 18:00").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Open Carrier Map")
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

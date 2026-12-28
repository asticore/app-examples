import SwiftUI

struct SecCardCompactOrderView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("IN TRANSIT")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Compact Order Tracking Card")
                    .font(.title2.bold())

                Text("Status card with carrier badge, ETA date, and 3-stop progress.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Arrives Wed")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("UPS Ground")
                        .font(.title3.bold())
                HStack {
                    Text("Order").foregroundStyle(.secondary)
                    Spacer()
                    Text("#ORD-90412").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Stop").foregroundStyle(.secondary)
                    Spacer()
                    Text("Seattle Hub").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Track Package")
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

import SwiftUI

struct SecHeaderSegmentedToggleView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("SEGMENTED")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Top Bar With Segmented Mode Switch")
                    .font(.title2.bold())

                Text("Dual-tab header switching cleanly between Overview and Activity views.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Mode")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("Overview | Feed")
                        .font(.title3.bold())
                HStack {
                    Text("Badge").foregroundStyle(.secondary)
                    Spacer()
                    Text("3 Unread").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Sync").foregroundStyle(.secondary)
                    Spacer()
                    Text("Realtime").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Switch View")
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

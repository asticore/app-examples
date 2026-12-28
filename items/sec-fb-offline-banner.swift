import SwiftUI

struct SecFbOfflineBannerView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("OFFLINE MODE")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Offline Sync Queue Status Banner")
                    .font(.title2.bold())

                Text("Graceful offline indicator showing queued local edits waiting for LTE.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Local Queue")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("3 Edits Saved")
                        .font(.title3.bold())
                HStack {
                    Text("Storage").foregroundStyle(.secondary)
                    Spacer()
                    Text("Encrypted SQLite").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Auto-Sync").foregroundStyle(.secondary)
                    Spacer()
                    Text("On Reconnect").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Retry Sync")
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

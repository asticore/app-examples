import SwiftUI

struct ScrMedOfflineDownloadsView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("OFFLINE")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Offline Library & Storage Manager Screen")
                    .font(.title2.bold())

                Text("Manage cached podcasts, PDFs, and course videos for flights.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Saved Storage")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("412 MB Used")
                        .font(.title3.bold())
                HStack {
                    Text("Episodes").foregroundStyle(.secondary)
                    Spacer()
                    Text("6 Cached Locally").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Wi-Fi Only").foregroundStyle(.secondary)
                    Spacer()
                    Text("Enabled ✓").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Download All Queue")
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

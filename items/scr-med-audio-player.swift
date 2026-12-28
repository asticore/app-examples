import SwiftUI

struct ScrMedAudioPlayerView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("PLAYING")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Full-Screen Podcast & Audio Player Screen")
                    .font(.title2.bold())

                Text("Scrubber bar, 15s/30s skip, 1.25x speed pill, sleep timer, and AirPlay.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Ep #49 · SQLite Edge")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("14:20 / 36:18")
                        .font(.title3.bold())
                HStack {
                    Text("Playback").foregroundStyle(.secondary)
                    Spacer()
                    Text("1.25x · Voice Boost").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Queue").foregroundStyle(.secondary)
                    Spacer()
                    Text("3 Episodes Left").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Pause / Chapters")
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

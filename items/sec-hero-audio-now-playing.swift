import SwiftUI

struct SecHeroAudioNowPlayingView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("NOW PLAYING")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Featured Podcast / Album Hero")
                    .font(.title2.bold())

                Text("Media hero displaying album artwork placeholder, episode title, and Play CTA.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Episode #49")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("36m 18s")
                        .font(.title3.bold())
                HStack {
                    Text("Speed").foregroundStyle(.secondary)
                    Spacer()
                    Text("1.25x Ready").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Offline").foregroundStyle(.secondary)
                    Spacer()
                    Text("Downloaded ✓").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Play Episode")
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

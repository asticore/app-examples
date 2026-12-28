import SwiftUI

struct ScrMedPhotoLightboxView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("GALLERY")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Editorial Photo Gallery & EXIF Sheet Screen")
                    .font(.title2.bold())

                Text("Swipeable high-res photo viewer with caption, camera EXIF, and Save action.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Kyoto Dawn Firing")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("4 of 12 Photos")
                        .font(.title3.bold())
                HStack {
                    Text("Camera").foregroundStyle(.secondary)
                    Spacer()
                    Text("Mamiya 7 · 80mm f/4").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Location").foregroundStyle(.secondary)
                    Spacer()
                    Text("Shigaraki Kiln").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Download Wallpaper")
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

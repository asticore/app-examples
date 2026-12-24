import SwiftUI

struct SocialFeedScreen: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 14) {
                ForEach(1...3, id: \.self) { i in
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Creator #\(i)").font(.subheadline.weight(.semibold))
                        RoundedRectangle(cornerRadius: 10).fill(Color.secondary.opacity(0.18)).frame(height: 120)
                        Text("Sharing our latest mobile design system update.").font(.subheadline)
                        HStack(spacing: 16) {
                            Label("42", systemImage: "heart")
                            Label("8", systemImage: "bubble.right").foregroundStyle(.secondary)
                        }
                        .font(.caption)
                    }
                    .padding(14)
                    .background(.background, in: RoundedRectangle(cornerRadius: 16))
                    .shadow(color: .black.opacity(0.06), radius: 6, y: 3)
                }
            }
            .padding(16)
        }
    }
}

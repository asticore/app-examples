import SwiftUI

struct SecHeroPromoGradientView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("LAUNCH")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Promo Spotlight Gradient Card")
                    .font(.title2.bold())

                Text("Rounded hero banner highlighting seasonal launch with bold action button.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Spring Drop")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("25% Off")
                        .font(.title3.bold())
                HStack {
                    Text("Code").foregroundStyle(.secondary)
                    Spacer()
                    Text("SPRING25").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Ends").foregroundStyle(.secondary)
                    Spacer()
                    Text("Sunday 23:59").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Shop Collection")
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

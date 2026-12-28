import SwiftUI

struct ScrProfAppearanceThemeView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("APPEARANCE")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Theme, Accent Color & Density Screen")
                    .font(.title2.bold())

                Text("In-app customization screen for Light/Dark/System mode and brand accent.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Active Theme")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("System · Indigo")
                        .font(.title3.bold())
                HStack {
                    Text("Contrast").foregroundStyle(.secondary)
                    Spacer()
                    Text("WCAG AAA").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Font Size").foregroundStyle(.secondary)
                    Spacer()
                    Text("Dynamic Type").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Apply Theme")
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

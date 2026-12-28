import SwiftUI

struct ScrSrchCommandPaletteView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("QUICK JUMP")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Mobile Global Command & Quick-Jump Screen")
                    .font(.title2.bold())

                Text("Keyboard-friendly quick-switcher jumping to boards, orders, or teammates.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Matches")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("6 Instant Actions")
                        .font(.title3.bold())
                HStack {
                    Text("Shortcut").foregroundStyle(.secondary)
                    Spacer()
                    Text("Cmd+K / Swipe Down").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Recent").foregroundStyle(.secondary)
                    Spacer()
                    Text("Q2 Revenue Board").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Run Selected")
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

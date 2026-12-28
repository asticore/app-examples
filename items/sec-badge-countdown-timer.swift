import SwiftUI

struct SecBadgeCountdownTimerView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("COUNTDOWN")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Flash Sale Countdown Pill Strip")
                    .font(.title2.bold())

                Text("Monospace hours/minutes/seconds urgency chip row.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Ends In")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("07h : 42m : 19s")
                        .font(.title3.bold())
                HStack {
                    Text("Offer").foregroundStyle(.secondary)
                    Spacer()
                    Text("25% Off").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Code").foregroundStyle(.secondary)
                    Spacer()
                    Text("FLASH25").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Shop Flash Sale")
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

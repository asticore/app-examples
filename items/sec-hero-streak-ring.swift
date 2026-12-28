import SwiftUI

struct SecHeroStreakRingView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("STREAK")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Daily Streak & Goal Ring Hero")
                    .font(.title2.bold())

                Text("Fitness/learning hero card pairing streak count with circular goal progress.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Daily Streak")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("14 Days")
                        .font(.title3.bold())
                HStack {
                    Text("Goal").foregroundStyle(.secondary)
                    Spacer()
                    Text("85% Complete").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Shield").foregroundStyle(.secondary)
                    Spacer()
                    Text("1 Freeze Left").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Log Today")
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

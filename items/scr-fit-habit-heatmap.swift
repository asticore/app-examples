import SwiftUI

struct ScrFitHabitHeatmapView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("STREAKS")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Weekly Habit Tracker & Streak Calendar Screen")
                    .font(.title2.bold())

                Text("7-day habit grid for reading, mobility, meditation, and hydration.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Consistency")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("91% This Month")
                        .font(.title3.bold())
                HStack {
                    Text("Mobility 10m").foregroundStyle(.secondary)
                    Spacer()
                    Text("6 / 7 Days ✓").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Reading").foregroundStyle(.secondary)
                    Spacer()
                    Text("14-Day Streak").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Check Off Today")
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

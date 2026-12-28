import SwiftUI

struct ScrFitTodayDashboardView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("TODAY")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Daily Activity Rings, Steps & Recovery Screen")
                    .font(.title2.bold())

                Text("Calm morning health overview tracking active mins, Zone 2, and hydration.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Move Goal")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("520 / 600 kcal")
                        .font(.title3.bold())
                HStack {
                    Text("Zone 2 Wk").foregroundStyle(.secondary)
                    Spacer()
                    Text("145 / 180 mins").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Resting HR").foregroundStyle(.secondary)
                    Spacer()
                    Text("54 bpm").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Start Workout")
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

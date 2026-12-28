import SwiftUI

struct ScrFitWorkoutLoggerView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("SET 3 OF 4")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Active Strength Set & Rest Timer Screen")
                    .font(.title2.bold())

                Text("Live gym logger recording weight, reps, RPE, and 90-second rest countdown.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Trap-Bar Deadlift")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("275 lbs × 5 (+10 lb)")
                        .font(.title3.bold())
                HStack {
                    Text("Last Week").foregroundStyle(.secondary)
                    Spacer()
                    Text("265 lbs × 5").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Volume").foregroundStyle(.secondary)
                    Spacer()
                    Text("6,840 lbs Total").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Log Set & Start 90s")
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

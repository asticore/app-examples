import SwiftUI

struct ScrFitSleepStagesView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("SLEEP REPORT")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Sleep Stages & Overnight HRV Screen")
                    .font(.title2.bold())

                Text("Clean sleep-duration bar contrasting Deep, REM, Light, and Awake windows.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Total Sleep")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("7h 42m (91 Score)")
                        .font(.title3.bold())
                HStack {
                    Text("Deep / REM").foregroundStyle(.secondary)
                    Spacer()
                    Text("1h 38m / 1h 52m").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Bedtime").foregroundStyle(.secondary)
                    Spacer()
                    Text("22:48 Consistent ✓").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("View 30-Day Avg")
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

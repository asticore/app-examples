import SwiftUI

struct SecStatsSleepRecoveryView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("READINESS")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Sleep & HRV Recovery Score Row")
                    .font(.title2.bold())

                Text("Health metric block comparing sleep duration, deep sleep, and readiness.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Sleep Score")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("91 / 100")
                        .font(.title3.bold())
                HStack {
                    Text("Duration").foregroundStyle(.secondary)
                    Spacer()
                    Text("7h 42m").fontWeight(.semibold)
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
                    Text("View Trends")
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

import SwiftUI

struct SecStatsSparklineMrrView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("MONTHLY MRR")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Revenue & Growth Metric Tile")
                    .font(.title2.bold())

                Text("KPI card highlighting MRR total, delta pill, and weekly trend bars.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Net MRR")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("$68,420 (+14%)")
                        .font(.title3.bold())
                HStack {
                    Text("Churn").foregroundStyle(.secondary)
                    Spacer()
                    Text("1.2% Low").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("NRR").foregroundStyle(.secondary)
                    Spacer()
                    Text("118%").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Open Analytics")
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

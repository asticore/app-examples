import SwiftUI

struct ScrHomeSaasPulseView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("COMMAND")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("SaaS Metrics Mobile Command Screen")
                    .font(.title2.bold())

                Text("Founder home screen with MRR hero, active users sparkline, and recent events.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Today’s Revenue")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("$6,410 (+18%)")
                        .font(.title3.bold())
                HStack {
                    Text("Active Trials").foregroundStyle(.secondary)
                    Spacer()
                    Text("42 Workspaces").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("P1 Incidents").foregroundStyle(.secondary)
                    Spacer()
                    Text("0 Open ✓").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("View Full Report")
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

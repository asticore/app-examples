import SwiftUI

struct ScrPayFeatureMatrixView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("COMPARE PLANS")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Free vs Pro vs Team Comparison Paywall")
                    .font(.title2.bold())

                Text("Scrollable plan matrix highlighting key limits and transparent overage rules.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Recommended")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("Team ($19/seat)")
                        .font(.title3.bold())
                HStack {
                    Text("Viewers").foregroundStyle(.secondary)
                    Spacer()
                    Text("Free Forever").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Audit Logs").foregroundStyle(.secondary)
                    Spacer()
                    Text("1-Year Retention").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Upgrade Workspace")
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

import SwiftUI

struct ScrOnbPlanStarterView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("TEMPLATES")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Onboarding Starter Template Chooser")
                    .font(.title2.bold())

                Text("Pick a pre-built dashboard template before landing on home screen.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Start Fast")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("3 Proven Boards")
                        .font(.title3.bold())
                HStack {
                    Text("SaaS Metrics").foregroundStyle(.secondary)
                    Spacer()
                    Text("MRR & Churn").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Ops").foregroundStyle(.secondary)
                    Spacer()
                    Text("SLAs & Latency").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Clone & Launch")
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

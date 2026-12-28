import SwiftUI

struct ScrPayTwoTierToggleView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("PRO PLAN")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Monthly vs Annual Paywall With 2 Months Free")
                    .font(.title2.bold())

                Text("Clear subscription upgrade screen comparing Monthly vs Annual savings.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Annual Billing")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("$79/mo (Save $240)")
                        .font(.title3.bold())
                HStack {
                    Text("Included").foregroundStyle(.secondary)
                    Spacer()
                    Text("Unlimited Boards + SSO").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Cancel").foregroundStyle(.secondary)
                    Spacer()
                    Text("1-Click Anytime").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Start 14-Day Free Trial")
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

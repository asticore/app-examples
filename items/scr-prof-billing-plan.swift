import SwiftUI

struct ScrProfBillingPlanView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("BILLING")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Subscription Plan & Invoices Screen")
                    .font(.title2.bold())

                Text("View active Pro plan, seat usage, card on file, and downloadable PDF receipts.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Pro Annual")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("$79/mo (10 Seats)")
                        .font(.title3.bold())
                HStack {
                    Text("Next Bill").foregroundStyle(.secondary)
                    Spacer()
                    Text("June 18, 2026").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Invoices").foregroundStyle(.secondary)
                    Spacer()
                    Text("Download PDF").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Manage Plan & Seats")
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

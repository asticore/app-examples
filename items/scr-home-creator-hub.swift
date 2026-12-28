import SwiftUI

struct ScrHomeCreatorHubView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("CREATOR")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Creator Analytics & Payout Home Screen")
                    .font(.title2.bold())

                Text("Creator mobile dashboard tracking subscribers, views, and Friday payout.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Paid Subscribers")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("1,002 ($7.2k/mo)")
                        .font(.title3.bold())
                HStack {
                    Text("Next ACH").foregroundStyle(.secondary)
                    Spacer()
                    Text("Friday $1,840").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Open Rate").foregroundStyle(.secondary)
                    Spacer()
                    Text("58.4% Avg").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("View Payouts")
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

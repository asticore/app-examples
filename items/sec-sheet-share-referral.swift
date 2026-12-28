import SwiftUI

struct SecSheetShareReferralView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("REFERRAL")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Share & Referral Copy Link Sheet")
                    .font(.title2.bold())

                Text("Bottom sheet displaying personal referral URL, QR code, and share targets.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Give $25, Get $25")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("northstar.io/r/alex")
                        .font(.title3.bold())
                HStack {
                    Text("Earned YTD").foregroundStyle(.secondary)
                    Spacer()
                    Text("$125.00").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Friends").foregroundStyle(.secondary)
                    Spacer()
                    Text("5 Joined").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Copy Invite Link")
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

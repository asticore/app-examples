import SwiftUI

struct ScrBkWaitlistClaimView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("WAITLIST")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Waitlist Slot Opened Claim Screen")
                    .font(.title2.bold())

                Text("Urgent 30-minute countdown screen to grab a newly opened prime reservation.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Hold Expires In")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("24m 18s Left")
                        .font(.title3.bold())
                HStack {
                    Text("Party").foregroundStyle(.secondary)
                    Spacer()
                    Text("2 Guests · 19:00").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Deposit").foregroundStyle(.secondary)
                    Spacer()
                    Text("$0 Hold").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Claim Table Now")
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

import SwiftUI

struct SecFormRatingFeedbackView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("FEEDBACK")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("5-Star Rating + Optional Note Form")
                    .font(.title2.bold())

                Text("Post-delivery feedback block with star selector and comment field.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Rate Experience")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("★ ★ ★ ★ ★")
                        .font(.title3.bold())
                HStack {
                    Text("Reward").foregroundStyle(.secondary)
                    Spacer()
                    Text("+150 Points").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Time").foregroundStyle(.secondary)
                    Spacer()
                    Text("15 Seconds").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Submit Rating")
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

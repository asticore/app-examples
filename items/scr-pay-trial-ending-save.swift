import SwiftUI

struct ScrPayTrialEndingSaveView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("TRIAL ENDS")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Trial Wrap-Up Offer With Honest Free Downgrade")
                    .font(.title2.bold())

                Text("Respectful end-of-trial paywall letting users keep Free Starter with 0 data loss.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("3 Days Left")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("Keep Pro (-20%)")
                        .font(.title3.bold())
                HStack {
                    Text("Or Downgrade").foregroundStyle(.secondary)
                    Spacer()
                    Text("Free Starter (0 Loss)").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Export").foregroundStyle(.secondary)
                    Spacer()
                    Text("CSV / JSON Always Free").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Continue With Pro")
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

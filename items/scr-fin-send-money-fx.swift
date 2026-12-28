import SwiftUI

struct ScrFinSendMoneyFxView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("SEND EUR")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("International FX Transfer Calculator Screen")
                    .font(.title2.bold())

                Text("Live currency converter showing mid-market rate, transparent fee, and arrival.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Recipient Gets")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("€7,831.90 EUR")
                        .font(.title3.bold())
                HStack {
                    Text("Rate Locked").foregroundStyle(.secondary)
                    Spacer()
                    Text("1 USD = 0.9214 EUR").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Arrival").foregroundStyle(.secondary)
                    Spacer()
                    Text("SEPA Instant (~30m)").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Review & Send Wire")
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

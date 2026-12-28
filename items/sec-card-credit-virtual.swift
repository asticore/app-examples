import SwiftUI

struct SecCardCreditVirtualView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("VIRTUAL CARD")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Virtual Corporate Card Preview")
                    .font(.title2.bold())

                Text("Masked card tile displaying monthly spend progress and freeze toggle.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Infra •••• 3309")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("$1,842 / $5,000")
                        .font(.title3.bold())
                HStack {
                    Text("Holder").foregroundStyle(.secondary)
                    Spacer()
                    Text("Marcus C.").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Auto-OCR").foregroundStyle(.secondary)
                    Spacer()
                    Text("Enabled").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Freeze Card")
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

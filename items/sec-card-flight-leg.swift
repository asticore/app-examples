import SwiftUI

struct SecCardFlightLegView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("FLIGHT AP 017")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Mobile Flight Leg Summary Card")
                    .font(.title2.bold())

                Text("Compact SFO → NRT boarding summary with gate, seat, and boarding time.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("SFO → NRT")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("Gate G94 · 14A")
                        .font(.title3.bold())
                HStack {
                    Text("Boarding").foregroundStyle(.secondary)
                    Spacer()
                    Text("11:00 Group 2").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Status").foregroundStyle(.secondary)
                    Spacer()
                    Text("On Time ✓").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Open Wallet Pass")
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

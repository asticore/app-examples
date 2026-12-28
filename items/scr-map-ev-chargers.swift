import SwiftUI

struct ScrMapEvChargersView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("350 KW STALLS")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("EV Fast-Charger Map & Stall Availability")
                    .font(.title2.bold())

                Text("Station finder filtering 150kW+ stalls with live open-connector counts.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Cascade Pass Plaza")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("6 of 8 Stalls Open")
                        .font(.title3.bold())
                HStack {
                    Text("Rate").foregroundStyle(.secondary)
                    Spacer()
                    Text("$0.36/kWh Member").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Amenities").foregroundStyle(.secondary)
                    Spacer()
                    Text("Espresso · Restrooms").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Route to Charger")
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

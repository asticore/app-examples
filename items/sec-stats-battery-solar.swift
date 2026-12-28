import SwiftUI

struct SecStatsBatterySolarView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("SOLAR + GRID")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Home Solar & Battery Flow Card")
                    .font(.title2.bold())

                Text("IoT energy summary showing solar generation, home load, and battery SOC.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Battery SOC")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("96% (25.9 kWh)")
                        .font(.title3.bold())
                HStack {
                    Text("Solar Now").foregroundStyle(.secondary)
                    Spacer()
                    Text("5.4 kW").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Grid Export").foregroundStyle(.secondary)
                    Spacer()
                    Text("+3.1 kW").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Manage Modes")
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

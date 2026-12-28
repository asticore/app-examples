import SwiftUI

struct ScrHomeIotSmartHomeView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("HOME CONTROL")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Smart Home Room & Climate Control Screen")
                    .font(.title2.bold())

                Text("Connected home dashboard toggling lights, thermostat 69°F, and lock state.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("All Systems OK")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("69°F · Locked ✓")
                        .font(.title3.bold())
                HStack {
                    Text("Front Door").foregroundStyle(.secondary)
                    Spacer()
                    Text("Locked (94% Bat)").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Solar").foregroundStyle(.secondary)
                    Spacer()
                    Text("+4.2 kW Clean").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Arm Away Mode")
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

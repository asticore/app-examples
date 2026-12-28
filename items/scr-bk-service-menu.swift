import SwiftUI

struct ScrBkServiceMenuView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("BOOKING")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Service Catalog & Duration Picker Screen")
                    .font(.title2.bold())

                Text("Salon/clinic/studio booking screen listing treatments, durations, and prices.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Select Service")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("45–90 Mins")
                        .font(.title3.bold())
                HStack {
                    Text("Popular").foregroundStyle(.secondary)
                    Spacer()
                    Text("Deep Tissue (75m)").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Cancel").foregroundStyle(.secondary)
                    Spacer()
                    Text("24h Free").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Choose Time Slot")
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

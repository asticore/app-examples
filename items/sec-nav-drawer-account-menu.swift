import SwiftUI

struct SecNavDrawerAccountMenuView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("SWITCHER")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Slide-Over Workspace Switcher Row")
                    .font(.title2.bold())

                Text("Compact account switcher row listing workspace initials and role badge.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Workspace")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("Northstar Labs")
                        .font(.title3.bold())
                HStack {
                    Text("Role").foregroundStyle(.secondary)
                    Spacer()
                    Text("Owner · Pro").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Members").foregroundStyle(.secondary)
                    Spacer()
                    Text("15 Seats").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Switch Org")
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

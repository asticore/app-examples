import SwiftUI

struct ScrOnbWorkspaceCreateView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("WORKSPACE")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Create Team Workspace Screen")
                    .font(.title2.bold())

                Text("Guided workspace naming, URL slug check, and invite-peers flow.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Name Your Team")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("northstar.io/acme")
                        .font(.title3.bold())
                HStack {
                    Text("Plan").foregroundStyle(.secondary)
                    Spacer()
                    Text("14-Day Pro Trial").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Card Needed").foregroundStyle(.secondary)
                    Spacer()
                    Text("No").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Create Workspace")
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

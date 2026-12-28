import SwiftUI

struct SecSheetDestructiveConfirmView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("CONFIRM")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Destructive Delete Confirmation Sheet")
                    .font(.title2.bold())

                Text("Safety sheet requiring explicit confirmation before workspace deletion.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Delete Workspace?")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("staging-v1")
                        .font(.title3.bold())
                HStack {
                    Text("Grace").foregroundStyle(.secondary)
                    Spacer()
                    Text("14-Day Archive").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Undo").foregroundStyle(.secondary)
                    Spacer()
                    Text("Export JSON First").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Delete Forever")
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

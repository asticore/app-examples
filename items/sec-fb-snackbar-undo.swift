import SwiftUI

struct SecFbSnackbarUndoView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("UNDO TOAST")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Floating Undo Toast / Snackbar")
                    .font(.title2.bold())

                Text("Bottom confirmation bar with 5-second Undo action after archive/delete.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Archived")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("Item Moved")
                        .font(.title3.bold())
                HStack {
                    Text("Duration").foregroundStyle(.secondary)
                    Spacer()
                    Text("5 Seconds").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Shortcut").foregroundStyle(.secondary)
                    Spacer()
                    Text("Cmd+Z").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Undo Action")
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

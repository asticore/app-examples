import SwiftUI

struct ScrChatSupportHelpView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("HELP DESK")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("In-App Support Bot-to-Engineer Handoff")
                    .font(.title2.bold())

                Text("Clean support chat showing matched runbook card and 1-tap Talk to Human.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Median Reply")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("8 Minutes")
                        .font(.title3.bold())
                HStack {
                    Text("Ticket").foregroundStyle(.secondary)
                    Spacer()
                    Text("#SUP-48291").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Status").foregroundStyle(.secondary)
                    Spacer()
                    Text("Engineer Assigned").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Message Engineer")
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

import SwiftUI

struct SecListChecklistTasksView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("CHECKLIST")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Interactive To-Do / Onboarding Checklist")
                    .font(.title2.bold())

                Text("Checkable task rows with completion badge and next-step deep link.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Setup Tasks")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("3 of 5 Done")
                        .font(.title3.bold())
                HStack {
                    Text("Postgres Sync").foregroundStyle(.secondary)
                    Spacer()
                    Text("Completed ✓").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Slack Alerts").foregroundStyle(.secondary)
                    Spacer()
                    Text("Pending").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Finish Setup")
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

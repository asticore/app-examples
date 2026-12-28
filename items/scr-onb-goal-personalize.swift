import SwiftUI

struct ScrOnbGoalPersonalizeView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("STEP 2 OF 3")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Goal Personalization Onboarding Screen")
                    .font(.title2.bold())

                Text("Selectable multi-chip interest picker tailoring home feed on Day 0.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Pick Your Focus")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("Finance · Fitness · Ops")
                        .font(.title3.bold())
                HStack {
                    Text("Selected").foregroundStyle(.secondary)
                    Spacer()
                    Text("2 Goals").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Skip").foregroundStyle(.secondary)
                    Spacer()
                    Text("Anytime").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Continue Setup")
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

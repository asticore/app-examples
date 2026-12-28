import SwiftUI

struct ScrBkUpcomingPassesView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("UPCOMING")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Upcoming Appointments & Reschedule Screen")
                    .font(.title2.bold())

                Text("Confirmed bookings agenda with calendar sync, directions, and 1-tap swap.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Next Visit")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("Fri May 22 · 14:00")
                        .font(.title3.bold())
                HStack {
                    Text("Provider").foregroundStyle(.secondary)
                    Spacer()
                    Text("Elena Vance").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Location").foregroundStyle(.secondary)
                    Spacer()
                    Text("Ballard Studio").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Add to Calendar")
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

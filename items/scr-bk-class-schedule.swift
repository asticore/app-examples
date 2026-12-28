import SwiftUI

struct ScrBkClassScheduleView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("TIMETABLE")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Weekly Studio Class Timetable Screen")
                    .font(.title2.bold())

                Text("Day-selector fitness/workshop schedule with remaining spot counters.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Thursday")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("6 Classes Open")
                        .font(.title3.bold())
                HStack {
                    Text("07:00 AM").foregroundStyle(.secondary)
                    Spacer()
                    Text("Reformer Flow (2 left)").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("18:00 PM").foregroundStyle(.secondary)
                    Spacer()
                    Text("Strength 45 (5 left)").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Reserve Spot #08")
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

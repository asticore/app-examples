import SwiftUI

struct ScrMapWalkRouteStatsView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("ROUTE LOGGED")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Recorded Trail / Run Route Summary Screen")
                    .font(.title2.bold())

                Text("Outdoor GPS route recap displaying distance, elevation gain, and mile splits.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Cougar Mtn Loop")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("10.4 mi · +1,640 ft")
                        .font(.title3.bold())
                HStack {
                    Text("Pace Avg").foregroundStyle(.secondary)
                    Spacer()
                    Text("8:24 / mi").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Shoes").foregroundStyle(.secondary)
                    Spacer()
                    Text("Pegasus Trail #2").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Export GPX File")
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

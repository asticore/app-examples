import SwiftUI

struct SecHeroWeatherSummaryView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("FORECAST")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Location Forecast & UV Hero Card")
                    .font(.title2.bold())

                Text("Clean meteorological summary card with high/low temps and hourly strip.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Seattle, WA")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("68° Clear")
                        .font(.title3.bold())
                HStack {
                    Text("UV Index").foregroundStyle(.secondary)
                    Spacer()
                    Text("6 High").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Humidity").foregroundStyle(.secondary)
                    Spacer()
                    Text("48% Comfortable").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("View 7-Day")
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

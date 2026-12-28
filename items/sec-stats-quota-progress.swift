import SwiftUI

struct SecStatsQuotaProgressView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("QUOTA")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("API Usage & Quota Meter Row")
                    .font(.title2.bold())

                Text("Developer usage bar displaying consumed requests and reset date.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Monthly Events")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("610k / 1M")
                        .font(.title3.bold())
                HStack {
                    Text("Reset").foregroundStyle(.secondary)
                    Spacer()
                    Text("June 1 UTC").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Burst").foregroundStyle(.secondary)
                    Spacer()
                    Text("Enabled").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Upgrade Quota")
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

import SwiftUI

struct ScrPayConsumableCreditsView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("CREDITS")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("One-Time Credit Pack & Top-Up Store Screen")
                    .font(.title2.bold())

                Text("In-app purchase screen offering 3 transparent credit bundles (never expire).")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Best Value")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("500 Credits ($39)")
                        .font(.title3.bold())
                HStack {
                    Text("Expiration").foregroundStyle(.secondary)
                    Spacer()
                    Text("Never Expires ✓").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Balance").foregroundStyle(.secondary)
                    Spacer()
                    Text("42 Credits Left").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Buy Credits via Store")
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

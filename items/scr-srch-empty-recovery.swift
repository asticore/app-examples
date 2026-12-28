import SwiftUI

struct ScrSrchEmptyRecoveryView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("NO MATCHES")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Zero-Results Search With Smart Suggestions")
                    .font(.title2.bold())

                Text("Helpful empty search state offering relaxed query pills and browse links.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Try Broadening")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("2 Suggestions")
                        .font(.title3.bold())
                HStack {
                    Text("Did You Mean").foregroundStyle(.secondary)
                    Spacer()
                    Text("Chronograph Watch").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Browse").foregroundStyle(.secondary)
                    Spacer()
                    Text("All New Arrivals").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Clear Query")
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

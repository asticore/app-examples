import SwiftUI

struct SecNavStepperBreadcrumbView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("STEPPER")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Checkout 3-Step Progress Indicator")
                    .font(.title2.bold())

                Text("Horizontal numbered progress bar for Cart, Shipping, and Payment.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Progress")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("Step 2 of 3")
                        .font(.title3.bold())
                HStack {
                    Text("Current").foregroundStyle(.secondary)
                    Spacer()
                    Text("Delivery Slot").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Next").foregroundStyle(.secondary)
                    Spacer()
                    Text("Apple / Google Pay").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Continue")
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

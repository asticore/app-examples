import SwiftUI

struct SecFormAddressShippingView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("ADDRESS")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Shipping Address Entry Form Group")
                    .font(.title2.bold())

                Text("Structured mobile form fields for Street, Apt, City, and Postal Code.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Delivery Details")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("Auto-Complete")
                        .font(.title3.bold())
                HStack {
                    Text("Validation").foregroundStyle(.secondary)
                    Spacer()
                    Text("USPS Verified").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Default").foregroundStyle(.secondary)
                    Spacer()
                    Text("Primary Home").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Save Address")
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

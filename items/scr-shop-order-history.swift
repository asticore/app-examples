import SwiftUI

struct ScrShopOrderHistoryView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("ORDERS")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Order History & Reorder Screen")
                    .font(.title2.bold())

                Text("Past purchases list with tracking status pills and 1-tap Buy Again.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Past Orders")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("6 Completed")
                        .font(.title3.bold())
                HStack {
                    Text("Latest").foregroundStyle(.secondary)
                    Spacer()
                    Text("#ORD-90412 Arrived").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Returns").foregroundStyle(.secondary)
                    Spacer()
                    Text("60-Day Free").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Reorder Essentials")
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

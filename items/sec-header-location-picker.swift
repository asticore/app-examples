import SwiftUI

struct SecHeaderLocationPickerView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("LOCATION")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Delivery Address Selector Top Bar")
                    .font(.title2.bold())

                Text("Commerce/food header with dropdown location pin and notification bell.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Deliver To")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("412 Mercer St")
                        .font(.title3.bold())
                HStack {
                    Text("ETA").foregroundStyle(.secondary)
                    Spacer()
                    Text("22–30 mins").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Fee").foregroundStyle(.secondary)
                    Spacer()
                    Text("$0.00 Express").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Change Pin")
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

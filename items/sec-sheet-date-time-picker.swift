import SwiftUI

struct SecSheetDateTimePickerView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("BOOK SLOT")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Appointment Slot Picker Sheet")
                    .font(.title2.bold())

                Text("Day strip + morning/afternoon time-slot grid inside a modal sheet.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Selected Slot")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("Thu May 28 · 10:30")
                        .font(.title3.bold())
                HStack {
                    Text("Duration").foregroundStyle(.secondary)
                    Spacer()
                    Text("45 Mins").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Timezone").foregroundStyle(.secondary)
                    Spacer()
                    Text("America/Los_Angeles").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Confirm Slot")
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

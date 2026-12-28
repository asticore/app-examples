import SwiftUI

struct SecListFaqExpandableView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("HELP & FAQ")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Expandable Accordion FAQ Rows")
                    .font(.title2.bold())

                Text("Native disclosure/accordion rows for billing and shipping answers.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Common Qs")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("4 Topics")
                        .font(.title3.bold())
                HStack {
                    Text("60-Day Returns").foregroundStyle(.secondary)
                    Spacer()
                    Text("Free Label").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Seats").foregroundStyle(.secondary)
                    Spacer()
                    Text("Prorated Daily").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Contact Support")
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

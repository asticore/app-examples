import SwiftUI

struct SecHeroMembershipPassView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("MEMBER PASS")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Digital Member QR Card Hero")
                    .font(.title2.bold())

                Text("High-contrast scannable pass card for gym, museum, or store checkout.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Gold Tier")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("1,450 Points")
                        .font(.title3.bold())
                HStack {
                    Text("Member ID").foregroundStyle(.secondary)
                    Spacer()
                    Text("#KG-884012").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Perks").foregroundStyle(.secondary)
                    Spacer()
                    Text("Free 2-Day Air").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Show Barcode")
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

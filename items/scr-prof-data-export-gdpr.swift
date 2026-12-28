import SwiftUI

struct ScrProfDataExportGdprView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("PRIVACY")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Privacy, Export & Account Deletion Screen")
                    .font(.title2.bold())

                Text("Self-serve GDPR JSON/CSV archive request and 14-day deletion controls.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Your Data")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("100% Portable")
                        .font(.title3.bold())
                HStack {
                    Text("Analytics").foregroundStyle(.secondary)
                    Spacer()
                    Text("Opted Out").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Retention").foregroundStyle(.secondary)
                    Spacer()
                    Text("Zero AI Training").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Request Archive ZIP")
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

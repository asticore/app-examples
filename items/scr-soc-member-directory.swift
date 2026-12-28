import SwiftUI

struct ScrSocMemberDirectoryView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("MEMBERS")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Community Builders Directory Screen")
                    .font(.title2.bold())

                Text("Searchable member cards showing role, city, and shared topic tags.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Builders")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("18,400 Members")
                        .font(.title3.bold())
                HStack {
                    Text("Pod").foregroundStyle(.secondary)
                    Spacer()
                    Text("Seattle / UTC-8").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("Topics").foregroundStyle(.secondary)
                    Spacer()
                    Text("Rust · Postgres").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Connect / Coffee")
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

import SwiftUI

struct AppKpiGrid: View {
    let metrics = [
        ("Revenue", "$24.8k", "+12%"),
        ("Orders", "1,284", "+8%"),
        ("Active", "4.9k", "+19%"),
        ("Retention", "94%", "+2%")
    ]
    let columns = [GridItem(.flexible()), GridItem(.flexible())]

    var body: some View {
        LazyVGrid(columns: columns, spacing: 12) {
            ForEach(metrics, id: \.0) { label, value, delta in
                VStack(alignment: .leading, spacing: 4) {
                    Text(label).font(.caption).foregroundStyle(.secondary)
                    Text(value).font(.title2.weight(.bold))
                    Text(delta).font(.caption2.weight(.semibold)).foregroundStyle(Color.accentColor)
                }
                .padding(14)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(.secondary.opacity(0.1), in: RoundedRectangle(cornerRadius: 14, style: .continuous))
            }
        }
        .padding(16)
    }
}

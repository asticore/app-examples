import SwiftUI

struct AppEmptyState: View {
    var onCreate: () -> Void = {}

    var body: some View {
        VStack(spacing: 10) {
            Image(systemName: "tray")
                .font(.system(size: 44))
                .foregroundStyle(Color.accentColor)
            Text("No items yet")
                .font(.title3.weight(.bold))
            Text("Create your first item to see activity right here.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
            Button("Create item", action: onCreate)
                .buttonStyle(.borderedProminent)
                .padding(.top, 4)
        }
        .padding(32)
        .frame(maxWidth: .infinity)
    }
}

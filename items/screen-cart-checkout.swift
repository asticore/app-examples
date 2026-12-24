import SwiftUI

struct CartCheckoutScreen: View {
    var onCheckout: () -> Void = {}

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Your bag (2)").font(.title2.weight(.bold))
            HStack { Text("Studio Headphones"); Spacer(); Text("$189").bold() }
            Divider()
            HStack { Text("Field Watch"); Spacer(); Text("$129").bold() }
            Spacer()
            HStack {
                Text("Total").font(.headline)
                Spacer()
                Text("$318.00").font(.title3.weight(.bold)).foregroundStyle(Color.accentColor)
            }
            Button(action: onCheckout) {
                Text("Checkout").frame(maxWidth: .infinity).padding(.vertical, 8)
            }
            .buttonStyle(.borderedProminent)
        }
        .padding(16)
    }
}

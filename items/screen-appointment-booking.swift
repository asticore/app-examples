import SwiftUI

struct AppointmentBookingScreen: View {
    let slots = ["9:00 AM", "10:30 AM", "1:00 PM", "3:15 PM"]
    @State private var selected = "9:00 AM"
    var onConfirm: (String) -> Void = { _ -> }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Book appointment").font(.title2.weight(.bold))
            Text("Thursday, May 14").foregroundStyle(.secondary)
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 10) {
                ForEach(slots, id: \.self) { slot in
                    Button(slot) { selected = slot }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 10)
                        .background(selected == slot ? Color.accentColor : Color.secondary.opacity(0.12), in: RoundedRectangle(cornerRadius: 10))
                        .foregroundStyle(selected == slot ? .white : .primary)
                }
            }
            Spacer()
            Button {
                onConfirm(selected)
            } label: {
                Text("Confirm \(selected)").frame(maxWidth: .infinity).padding(.vertical, 8)
            }
            .buttonStyle(.borderedProminent)
        }
        .padding(20)
    }
}

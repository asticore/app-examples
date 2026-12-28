import SwiftUI

struct ScrMedVideoChaptersView: View {
    var onAction: () -> Void = {}

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                Text("LESSON 03")
                    .font(.caption.weight(.bold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(Color.accentColor.opacity(0.14))
                    .foregroundStyle(Color.accentColor)
                    .clipShape(Capsule())

                Text("Video Course Lesson + Chapter List Screen")
                    .font(.title2.bold())

                Text("16:9 player area paired with clickable timestamped chapter rows.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                VStack(alignment: .leading, spacing: 10) {
                    Text("Raft Leader Election")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(Color.accentColor)
                    Text("28m HD Video")
                        .font(.title3.bold())
                HStack {
                    Text("00:00").foregroundStyle(.secondary)
                    Spacer()
                    Text("Split-Brain Scenarios").fontWeight(.semibold)
                }
                Divider()
                HStack {
                    Text("12:40").foregroundStyle(.secondary)
                    Spacer()
                    Text("Fault Injection Demo").fontWeight(.semibold)
                }
                }
                .padding(16)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16))

                Button(action: onAction) {
                    Text("Mark Lesson Complete")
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

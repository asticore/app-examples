import SwiftUI

struct DashboardHomeScreen: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 8) {
                    AppKpiGrid()
                    AppHeroBanner()
                }
            }
            .navigationTitle("Good morning, Alex")
        }
    }
}

import SwiftUI

struct AppBottomTabBar: View {
    @State private var selected = 0

    var body: some View {
        TabView(selection: $selected) {
            Text("Home").tabItem { Label("Home", systemImage: "house.fill") }.tag(0)
            Text("Shop").tabItem { Label("Shop", systemImage: "bag.fill") }.tag(1)
            Text("Saved").tabItem { Label("Saved", systemImage: "heart.fill") }.tag(2)
            Text("Profile").tabItem { Label("Profile", systemImage: "person.fill") }.tag(3)
        }
    }
}

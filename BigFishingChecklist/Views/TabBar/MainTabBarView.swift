import SwiftUI

struct MainTabBarView: View {
    var body: some View {
        TabView {
            ChecklistView()
                .tabItem {
                    Label("Checklist", systemImage: Constants.SFSymbols.checklist)
                }
            
            InventoryView()
                .tabItem {
                    Label("Inventory", systemImage: Constants.SFSymbols.inventory)
                }
            
            FishView()
                .tabItem {
                    Label("Fish", systemImage: Constants.SFSymbols.fish)
                }
            
            LocationsView()
                .tabItem {
                    Label("Locations", systemImage: Constants.SFSymbols.location)
                }
        }
    }
}

#Preview {
    MainTabBarView()
}

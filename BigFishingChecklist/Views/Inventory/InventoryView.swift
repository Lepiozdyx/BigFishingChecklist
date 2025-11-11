import SwiftUI

struct InventoryView: View {
    @StateObject private var viewModel = InventoryViewModel()
    @State private var showingAddSheet = false
    
    var body: some View {
        NavigationStack {
            Group {
                if viewModel.items.isEmpty {
                    EmptyStateView(
                        icon: Constants.SFSymbols.inventory,
                        description: "Add your fishing gear and equipment to keep track of your inventory. Include photos, quantities, and descriptions."
                    )
                    .padding()
                } else {
                    ScrollView {
                        VStack(spacing: 16) {
                            Button(action: { showingAddSheet = true }) {
                                HStack {
                                    Image(systemName: Constants.SFSymbols.add)
                                    Text("Add Item")
                                }
                                .primaryButtonStyle()
                            }
                            .padding(.horizontal)
                            
                            ForEach(viewModel.items) { item in
                                NavigationLink {
                                    EditInventoryView(viewModel: viewModel, item: item)
                                } label: {
                                    InventoryCardView(item: item)
                                }
                                .buttonStyle(.plain)
                                .padding(.horizontal)
                            }
                        }
                        .padding(.vertical)
                    }
                }
            }
            .navigationTitle("Inventory")
            .toolbar {
                if viewModel.items.isEmpty {
                    ToolbarItem(placement: .primaryAction) {
                        Button(action: { showingAddSheet = true }) {
                            Image(systemName: Constants.SFSymbols.add)
                                .foregroundStyle(.accent)
                        }
                    }
                }
            }
            .sheet(isPresented: $showingAddSheet) {
                AddInventorySheet(viewModel: viewModel)
            }
        }
    }
}

#Preview {
    InventoryView()
}


import SwiftUI

struct FishView: View {
    @StateObject private var viewModel = FishViewModel()
    @State private var showingAddSheet = false
    
    var body: some View {
        NavigationStack {
            Group {
                if viewModel.catches.isEmpty {
                    EmptyStateView(
                        icon: Constants.SFSymbols.fish,
                        description: "Record your catches here! Add the fish type, quantity, and photos to build your fishing journal."
                    )
                    .padding()
                } else {
                    ScrollView {
                        VStack(spacing: 16) {
                            Button(action: { showingAddSheet = true }) {
                                HStack {
                                    Image(systemName: Constants.SFSymbols.add)
                                    Text("Add Catch")
                                }
                                .primaryButtonStyle()
                            }
                            .padding(.horizontal)
                            
                            ForEach(viewModel.catches) { fishCatch in
                                NavigationLink {
                                    EditFishView(viewModel: viewModel, fishCatch: fishCatch)
                                } label: {
                                    FishCardView(fishCatch: fishCatch)
                                }
                                .buttonStyle(.plain)
                                .padding(.horizontal)
                            }
                        }
                        .padding(.vertical)
                    }
                }
            }
            .navigationTitle("Fish")
            .toolbar {
                if viewModel.catches.isEmpty {
                    ToolbarItem(placement: .primaryAction) {
                        Button(action: { showingAddSheet = true }) {
                            Image(systemName: Constants.SFSymbols.add)
                                .foregroundStyle(.accent)
                        }
                    }
                }
            }
            .sheet(isPresented: $showingAddSheet) {
                AddFishSheet(viewModel: viewModel)
            }
        }
    }
}

#Preview {
    FishView()
}


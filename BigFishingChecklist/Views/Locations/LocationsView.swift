import SwiftUI

struct LocationsView: View {
    @StateObject private var viewModel = LocationViewModel()
    @State private var showingAddSheet = false
    
    var body: some View {
        NavigationStack {
            Group {
                if viewModel.locations.isEmpty {
                    EmptyStateView(
                        icon: Constants.SFSymbols.location,
                        description: "Mark your favorite fishing spots on the map. Add photos, descriptions, and coordinates to remember the best locations."
                    )
                    .padding()
                } else {
                    ScrollView {
                        VStack(spacing: 16) {
                            Button(action: { showingAddSheet = true }) {
                                HStack {
                                    Image(systemName: Constants.SFSymbols.add)
                                    Text("Add Location")
                                }
                                .primaryButtonStyle()
                            }
                            .padding(.horizontal)
                            
                            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 2), spacing: 8) {
                                ForEach(viewModel.locations) { location in
                                    NavigationLink {
                                        EditLocationView(viewModel: viewModel, location: location)
                                    } label: {
                                        LocationCardView(location: location)
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                            .padding(.horizontal)
                        }
                        .padding(.vertical)
                    }
                }
            }
            .navigationTitle("Locations")
            .toolbar {
                if viewModel.locations.isEmpty {
                    ToolbarItem(placement: .primaryAction) {
                        Button(action: { showingAddSheet = true }) {
                            Image(systemName: Constants.SFSymbols.add)
                                .foregroundStyle(.accent)
                        }
                    }
                }
            }
            .sheet(isPresented: $showingAddSheet) {
                AddLocationSheet(viewModel: viewModel)
            }
        }
    }
}

#Preview {
    LocationsView()
}


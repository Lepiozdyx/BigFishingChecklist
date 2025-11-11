import SwiftUI

struct ChecklistView: View {
    @StateObject private var viewModel = ChecklistViewModel()
    @State private var showingAddSheet = false
    
    var body: some View {
        NavigationStack {
            Group {
                if viewModel.checklists.isEmpty {
                    EmptyStateView(
                        icon: Constants.SFSymbols.checklist,
                        description: "Create your first checklist to organize your fishing trip. Select a date, choose your target fish, and pick the gear you need."
                    )
                    .padding()
                } else {
                    ScrollView {
                        VStack(spacing: 16) {
                            Button(action: { showingAddSheet = true }) {
                                HStack {
                                    Image(systemName: Constants.SFSymbols.add)
                                    Text("Add Checklist")
                                }
                                .primaryButtonStyle()
                            }
                            .padding(.horizontal)
                            
                            ForEach(viewModel.checklists) { checklist in
                                NavigationLink {
                                    ChecklistDetailView(viewModel: viewModel, checklist: checklist)
                                } label: {
                                    ChecklistCardView(checklist: checklist) {
                                        viewModel.deleteChecklist(checklist)
                                    }
                                }
                                .buttonStyle(.plain)
                                .padding(.horizontal)
                            }
                        }
                        .padding(.vertical)
                    }
                }
            }
            .navigationTitle("Checklist")
            .toolbar {
                if viewModel.checklists.isEmpty {
                    ToolbarItem(placement: .primaryAction) {
                        Button(action: { showingAddSheet = true }) {
                            Image(systemName: Constants.SFSymbols.add)
                                .foregroundStyle(.accent)
                        }
                    }
                }
            }
            .sheet(isPresented: $showingAddSheet) {
                AddChecklistSheet(viewModel: viewModel)
            }
        }
    }
}

#Preview {
    ChecklistView()
}


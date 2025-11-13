import SwiftUI

struct ChecklistDetailView: View {
    @ObservedObject var viewModel: ChecklistViewModel
    let checklist: FishingChecklist
    
    private var currentChecklist: FishingChecklist? {
        viewModel.checklists.first { $0.id == checklist.id }
    }
    
    var body: some View {
        Group {
            if let checklist = currentChecklist {
                List {
                    Section {
                        HStack {
                            Text("Fish Type")
                                .foregroundColor(.secondary)
                            Spacer()
                            Text(checklist.fishType)
                        }
                        
                        HStack {
                            Text("Date")
                                .foregroundColor(.secondary)
                            Spacer()
                            Text(checklist.date.displayFormat)
                        }
                    }
                    
                    Section {
                        HStack {
                            Text("Progress")
                                .foregroundColor(.secondary)
                            Spacer()
                            Text("\(checklist.checkedCount)/\(checklist.totalCount)")
                        }
                        
                        ProgressView(value: checklist.progress)
                            .tint(.accentColor)
                    }
                    
                    Section("What to Take") {
                        ForEach(checklist.items) { item in
                            Button {
                                viewModel.toggleItem(checklistId: checklist.id, itemId: item.id)
                            } label: {
                                HStack {
                                    Image(systemName: item.isChecked ? Constants.SFSymbols.checkmark : Constants.SFSymbols.circle)
                                        .foregroundColor(item.isChecked ? .accentColor : .secondary)
                                    Text(item.name)
                                        .foregroundColor(.primary)
                                }
                            }
                        }
                    }
                }
                .navigationTitle("Checklist Details")
                .navigationBarTitleDisplayMode(.inline)
            } else {
                Text("Checklist not found")
            }
        }
    }
}

#Preview {
    NavigationStack {
        ChecklistDetailView(
            viewModel: ChecklistViewModel(),
            checklist: FishingChecklist(
                date: Date(),
                fishType: "Carp",
                items: [
                    ChecklistItem(name: "Rod", isChecked: true),
                    ChecklistItem(name: "Hooks", isChecked: false),
                    ChecklistItem(name: "Reel", isChecked: false)
                ]
            )
        )
    }
}




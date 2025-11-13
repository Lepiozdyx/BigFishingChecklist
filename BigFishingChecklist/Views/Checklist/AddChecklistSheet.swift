import SwiftUI

struct AddChecklistSheet: View {
    @Environment(\.dismiss) private var dismiss
    @ObservedObject var viewModel: ChecklistViewModel
    
    @State private var selectedDate = Date()
    @State private var selectedFish = Constants.FishTypes.all[0]
    @State private var selectedItems: Set<String> = []
    
    private var canSave: Bool {
        !selectedItems.isEmpty
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    DatePicker("Fishing Date", selection: $selectedDate, displayedComponents: .date)
                }
                
                Section {
                    Picker("Fish Type", selection: $selectedFish) {
                        ForEach(Constants.FishTypes.all, id: \.self) { fish in
                            Text(fish).tag(fish)
                        }
                    }
                    .pickerStyle(.menu)
                }
                
                Section("What to Take") {
                    ForEach(Constants.GearItems.all, id: \.self) { item in
                        HStack {
                            Text(item)
                            Spacer()
                            Image(systemName: selectedItems.contains(item) ? Constants.SFSymbols.checkmark : Constants.SFSymbols.circle)
                                .foregroundColor(selectedItems.contains(item) ? .accentColor : .secondary)
                        }
                        .contentShape(Rectangle())
                        .onTapGesture {
                            if selectedItems.contains(item) {
                                selectedItems.remove(item)
                            } else {
                                selectedItems.insert(item)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Add Checklist")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        saveChecklist()
                    }
                    .disabled(!canSave)
                }
            }
        }
    }
    
    private func saveChecklist() {
        let items = selectedItems.map { ChecklistItem(name: $0) }
        let checklist = FishingChecklist(date: selectedDate, fishType: selectedFish, items: items)
        viewModel.addChecklist(checklist)
        dismiss()
    }
}

#Preview {
    AddChecklistSheet(viewModel: ChecklistViewModel())
}




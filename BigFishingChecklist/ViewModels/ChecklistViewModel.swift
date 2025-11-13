import Foundation
import Combine

final class ChecklistViewModel: ObservableObject {
    @Published var checklists: [FishingChecklist] = []
    
    private let persistenceManager = PersistenceManager.shared
    
    init() {
        loadChecklists()
    }
    
    func loadChecklists() {
        checklists = persistenceManager.load(forKey: Constants.UserDefaultsKeys.checklists)
        sortChecklists()
    }
    
    func addChecklist(_ checklist: FishingChecklist) {
        checklists.append(checklist)
        sortChecklists()
        saveChecklists()
    }
    
    func deleteChecklist(_ checklist: FishingChecklist) {
        checklists.removeAll { $0.id == checklist.id }
        saveChecklists()
    }
    
    func updateChecklist(_ checklist: FishingChecklist) {
        if let index = checklists.firstIndex(where: { $0.id == checklist.id }) {
            checklists[index] = checklist
            sortChecklists()
            saveChecklists()
        }
    }
    
    func toggleItem(checklistId: UUID, itemId: UUID) {
        guard let checklistIndex = checklists.firstIndex(where: { $0.id == checklistId }),
              let itemIndex = checklists[checklistIndex].items.firstIndex(where: { $0.id == itemId }) else {
            return
        }
        
        checklists[checklistIndex].items[itemIndex].isChecked.toggle()
        saveChecklists()
    }
    
    private func saveChecklists() {
        persistenceManager.save(checklists, forKey: Constants.UserDefaultsKeys.checklists)
    }
    
    private func sortChecklists() {
        checklists.sort { $0.date < $1.date }
    }
}



import Foundation

struct FishingChecklist: Identifiable, Codable, Equatable {
    let id: UUID
    let date: Date
    let fishType: String
    var items: [ChecklistItem]
    
    var progress: Double {
        guard !items.isEmpty else { return 0 }
        let checkedCount = items.filter { $0.isChecked }.count
        return Double(checkedCount) / Double(items.count)
    }
    
    var checkedCount: Int {
        items.filter { $0.isChecked }.count
    }
    
    var totalCount: Int {
        items.count
    }
    
    init(id: UUID = UUID(), date: Date, fishType: String, items: [ChecklistItem]) {
        self.id = id
        self.date = date
        self.fishType = fishType
        self.items = items
    }
}




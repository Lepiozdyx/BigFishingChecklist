import Foundation

struct ChecklistItem: Identifiable, Codable, Equatable {
    let id: UUID
    let name: String
    var isChecked: Bool
    
    init(id: UUID = UUID(), name: String, isChecked: Bool = false) {
        self.id = id
        self.name = name
        self.isChecked = isChecked
    }
}




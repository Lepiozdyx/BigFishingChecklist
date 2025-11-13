import Foundation

struct InventoryItem: Identifiable, Codable, Equatable {
    let id: UUID
    var name: String
    var quantity: Int
    var itemDescription: String?
    var imageName: String?
    
    init(id: UUID = UUID(), name: String, quantity: Int, itemDescription: String? = nil, imageName: String? = nil) {
        self.id = id
        self.name = name
        self.quantity = quantity
        self.itemDescription = itemDescription
        self.imageName = imageName
    }
}




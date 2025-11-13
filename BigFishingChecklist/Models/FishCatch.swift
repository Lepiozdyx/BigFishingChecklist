import Foundation

struct FishCatch: Identifiable, Codable, Equatable {
    let id: UUID
    var name: String
    var quantity: Int
    var catchDescription: String?
    var imageName: String?
    
    init(id: UUID = UUID(), name: String, quantity: Int, catchDescription: String? = nil, imageName: String? = nil) {
        self.id = id
        self.name = name
        self.quantity = quantity
        self.catchDescription = catchDescription
        self.imageName = imageName
    }
}




import Foundation

struct Location: Identifiable, Codable, Equatable {
    let id: UUID
    var name: String
    var latitude: Double?
    var longitude: Double?
    var locationDescription: String?
    var imageName: String?
    
    init(id: UUID = UUID(), name: String, latitude: Double? = nil, longitude: Double? = nil, locationDescription: String? = nil, imageName: String? = nil) {
        self.id = id
        self.name = name
        self.latitude = latitude
        self.longitude = longitude
        self.locationDescription = locationDescription
        self.imageName = imageName
    }
}




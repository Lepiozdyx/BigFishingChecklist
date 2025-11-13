import Foundation
import UIKit
import Combine

final class LocationViewModel: ObservableObject {
    @Published var locations: [Location] = []
    
    private let persistenceManager = PersistenceManager.shared
    private let photoManager = PhotoManager.shared
    
    init() {
        loadLocations()
    }
    
    func loadLocations() {
        locations = persistenceManager.load(forKey: Constants.UserDefaultsKeys.locations)
    }
    
    func addLocation(_ location: Location, image: UIImage?) {
        var newLocation = location
        if let image = image, let imageName = photoManager.savePhoto(image) {
            newLocation.imageName = imageName
        }
        locations.append(newLocation)
        saveLocations()
    }
    
    func updateLocation(_ location: Location, image: UIImage?, deleteOldImage: Bool) {
        guard let index = locations.firstIndex(where: { $0.id == location.id }) else { return }
        
        var updatedLocation = location
        
        if deleteOldImage, let oldImageName = locations[index].imageName {
            photoManager.deletePhoto(named: oldImageName)
            updatedLocation.imageName = nil
        }
        
        if let image = image, let imageName = photoManager.savePhoto(image) {
            if let oldImageName = locations[index].imageName {
                photoManager.deletePhoto(named: oldImageName)
            }
            updatedLocation.imageName = imageName
        }
        
        locations[index] = updatedLocation
        saveLocations()
    }
    
    func deleteLocation(_ location: Location) {
        if let imageName = location.imageName {
            photoManager.deletePhoto(named: imageName)
        }
        locations.removeAll { $0.id == location.id }
        saveLocations()
    }
    
    private func saveLocations() {
        persistenceManager.save(locations, forKey: Constants.UserDefaultsKeys.locations)
    }
}




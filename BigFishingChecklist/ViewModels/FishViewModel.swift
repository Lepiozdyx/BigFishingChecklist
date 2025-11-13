import Foundation
import UIKit
import Combine

final class FishViewModel: ObservableObject {
    @Published var catches: [FishCatch] = []
    
    private let persistenceManager = PersistenceManager.shared
    private let photoManager = PhotoManager.shared
    
    init() {
        loadCatches()
    }
    
    func loadCatches() {
        catches = persistenceManager.load(forKey: Constants.UserDefaultsKeys.catches)
    }
    
    func addCatch(_ fishCatch: FishCatch, image: UIImage?) {
        var newCatch = fishCatch
        if let image = image, let imageName = photoManager.savePhoto(image) {
            newCatch.imageName = imageName
        }
        catches.append(newCatch)
        saveCatches()
    }
    
    func updateCatch(_ fishCatch: FishCatch, image: UIImage?, deleteOldImage: Bool) {
        guard let index = catches.firstIndex(where: { $0.id == fishCatch.id }) else { return }
        
        var updatedCatch = fishCatch
        
        if deleteOldImage, let oldImageName = catches[index].imageName {
            photoManager.deletePhoto(named: oldImageName)
            updatedCatch.imageName = nil
        }
        
        if let image = image, let imageName = photoManager.savePhoto(image) {
            if let oldImageName = catches[index].imageName {
                photoManager.deletePhoto(named: oldImageName)
            }
            updatedCatch.imageName = imageName
        }
        
        catches[index] = updatedCatch
        saveCatches()
    }
    
    func deleteCatch(_ fishCatch: FishCatch) {
        if let imageName = fishCatch.imageName {
            photoManager.deletePhoto(named: imageName)
        }
        catches.removeAll { $0.id == fishCatch.id }
        saveCatches()
    }
    
    private func saveCatches() {
        persistenceManager.save(catches, forKey: Constants.UserDefaultsKeys.catches)
    }
}




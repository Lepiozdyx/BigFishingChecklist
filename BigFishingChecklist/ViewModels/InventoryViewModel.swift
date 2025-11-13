import Foundation
import UIKit
import Combine

final class InventoryViewModel: ObservableObject {
    @Published var items: [InventoryItem] = []
    
    private let persistenceManager = PersistenceManager.shared
    private let photoManager = PhotoManager.shared
    
    init() {
        loadItems()
    }
    
    func loadItems() {
        items = persistenceManager.load(forKey: Constants.UserDefaultsKeys.inventory)
    }
    
    func addItem(_ item: InventoryItem, image: UIImage?) {
        var newItem = item
        if let image = image, let imageName = photoManager.savePhoto(image) {
            newItem.imageName = imageName
        }
        items.append(newItem)
        saveItems()
    }
    
    func updateItem(_ item: InventoryItem, image: UIImage?, deleteOldImage: Bool) {
        guard let index = items.firstIndex(where: { $0.id == item.id }) else { return }
        
        var updatedItem = item
        
        if deleteOldImage, let oldImageName = items[index].imageName {
            photoManager.deletePhoto(named: oldImageName)
            updatedItem.imageName = nil
        }
        
        if let image = image, let imageName = photoManager.savePhoto(image) {
            if let oldImageName = items[index].imageName {
                photoManager.deletePhoto(named: oldImageName)
            }
            updatedItem.imageName = imageName
        }
        
        items[index] = updatedItem
        saveItems()
    }
    
    func deleteItem(_ item: InventoryItem) {
        if let imageName = item.imageName {
            photoManager.deletePhoto(named: imageName)
        }
        items.removeAll { $0.id == item.id }
        saveItems()
    }
    
    private func saveItems() {
        persistenceManager.save(items, forKey: Constants.UserDefaultsKeys.inventory)
    }
}




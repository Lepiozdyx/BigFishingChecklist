import Foundation
import Combine

enum Constants {
    enum FishTypes {
        static let all = ["Pike", "Bream", "Catfish", "Carp", "Trout", "Sturgeon", "Herring", "Cod"]
    }
    
    enum GearItems {
        static let all = ["Rod", "Hooks", "Reel", "Worms", "Bait", "Tackle Box", "Fishing Line", "Sinkers", "Bobbers"]
    }
    
    enum SFSymbols {
        static let checklist = "list.bullet"
        static let inventory = "shippingbox"
        static let fish = "fish.fill"
        static let location = "mappin.and.ellipse"
        static let add = "plus"
        static let delete = "trash"
        static let photo = "photo"
        static let photoPlaceholder = "photo.on.rectangle.angled"
        static let checkmark = "checkmark.circle.fill"
        static let circle = "circle"
        static let map = "map"
        static let change = "square.and.pencil"
    }
    
    enum UserDefaultsKeys {
        static let checklists = "fishing_checklists"
        static let inventory = "inventory_items"
        static let catches = "fish_catches"
        static let locations = "fishing_locations"
    }
}




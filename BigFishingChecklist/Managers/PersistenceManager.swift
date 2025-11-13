import Foundation

final class PersistenceManager {
    static let shared = PersistenceManager()
    
    private let userDefaults = UserDefaults.standard
    
    private init() {}
    
    func save<T: Codable>(_ items: [T], forKey key: String) {
        if let encoded = try? JSONEncoder().encode(items) {
            userDefaults.set(encoded, forKey: key)
        }
    }
    
    func load<T: Codable>(forKey key: String) -> [T] {
        guard let data = userDefaults.data(forKey: key),
              let decoded = try? JSONDecoder().decode([T].self, from: data) else {
            return []
        }
        return decoded
    }
    
    func delete(forKey key: String) {
        userDefaults.removeObject(forKey: key)
    }
}




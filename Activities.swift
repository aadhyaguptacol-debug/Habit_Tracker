import Foundation
import Observation

/// Observable store managing tracked activities with automatic `UserDefaults` persistence.
@Observable
final class Activities {
    @ObservationIgnored private let userDefaults: UserDefaults
    @ObservationIgnored private let storageKey: String

    var items = [Activity]() {
        didSet {
            save()
        }
    }

    init(userDefaults: UserDefaults = .standard, storageKey: String = "SavedActivities") {
        self.userDefaults = userDefaults
        self.storageKey = storageKey

        if let data = userDefaults.data(forKey: storageKey),
           let decodedItems = try? JSONDecoder().decode([Activity].self, from: data) {
            self.items = decodedItems
        } else {
            self.items = []
        }
    }

    private func save() {
        if let encodedData = try? JSONEncoder().encode(items) {
            userDefaults.set(encodedData, forKey: storageKey)
        }
    }
}

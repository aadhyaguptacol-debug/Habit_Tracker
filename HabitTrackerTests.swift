import Foundation
import Testing
@testable import HabitTracker

@Suite("HabitTracker Model and Persistence Tests")
struct HabitTrackerTests {
    private func makeIsolatedDefaults() -> (UserDefaults, String) {
        let suiteName = "com.example.HabitTrackerTests.\(UUID().uuidString)"
        let defaults = UserDefaults(suiteName: suiteName)!
        defaults.removePersistentDomain(forName: suiteName)
        return (defaults, suiteName)
    }

    @Test("Activity defaults to zero completions and supports Equatable and Codable")
    func activityDefaultsAndCodable() throws {
        let activity = Activity(title: "Run 5K", description: "Morning jog")
        #expect(activity.completionCount == 0)
        #expect(activity.title == "Run 5K")
        #expect(activity.description == "Morning jog")

        let data = try JSONEncoder().encode(activity)
        let decoded = try JSONDecoder().decode(Activity.self, from: data)
        #expect(decoded == activity)
    }

    @Test("Activities loads empty array when UserDefaults has no saved data")
    func activitiesStartsEmpty() {
        let (defaults, suiteName) = makeIsolatedDefaults()
        defer { defaults.removePersistentDomain(forName: suiteName) }

        let store = Activities(userDefaults: defaults, storageKey: "test_items")
        #expect(store.items.isEmpty)
    }

    @Test("Activities persists added, updated, and deleted items to UserDefaults")
    func activitiesPersistenceRoundTrip() {
        let (defaults, suiteName) = makeIsolatedDefaults()
        defer { defaults.removePersistentDomain(forName: suiteName) }

        let key = "test_items"
        let store = Activities(userDefaults: defaults, storageKey: key)

        let guitar = Activity(title: "Practice Guitar", description: "15 minutes of scales")
        let reading = Activity(title: "Read", description: "20 pages")
        store.items.append(guitar)
        store.items.append(reading)

        // Verify a new Activities instance restores the persisted items.
        let reloadedStore = Activities(userDefaults: defaults, storageKey: key)
        #expect(reloadedStore.items == [guitar, reading])

        // Increment completion count using firstIndex(of:) and replace at index.
        if let index = reloadedStore.items.firstIndex(of: guitar) {
            var updated = guitar
            updated.completionCount += 1
            reloadedStore.items[index] = updated
        }

        let afterIncrementStore = Activities(userDefaults: defaults, storageKey: key)
        #expect(afterIncrementStore.items.first?.completionCount == 1)

        // Delete item and verify persistence.
        afterIncrementStore.items.remove(atOffsets: IndexSet(integer: 0))
        let afterDeleteStore = Activities(userDefaults: defaults, storageKey: key)
        #expect(afterDeleteStore.items == [reading])
    }
}

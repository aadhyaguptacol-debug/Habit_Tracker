import Foundation

/// A habit or activity tracked by the user.
struct Activity: Identifiable, Codable, Equatable {
    var id = UUID()
    var title: String
    var description: String
    var completionCount = 0
}

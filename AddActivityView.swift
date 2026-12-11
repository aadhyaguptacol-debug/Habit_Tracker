import SwiftUI

/// Modal form for creating and saving a new tracked activity.
struct AddActivityView: View {
    let activities: Activities

    @Environment(\.dismiss) private var dismiss

    @State private var title = ""
    @State private var description = ""

    private var trimmedTitle: String {
        title.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private var isSaveDisabled: Bool {
        trimmedTitle.isEmpty
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Habit Details") {
                    TextField("Title (e.g., Practice Piano)", text: $title)
                    TextField("Description (optional)", text: $description, axis: .vertical)
                        .lineLimit(3...6)
                }
            }
            .navigationTitle("New Habit")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        saveActivity()
                    }
                    .disabled(isSaveDisabled)
                }
            }
        }
    }

    private func saveActivity() {
        let trimmedDescription = description.trimmingCharacters(in: .whitespacesAndNewlines)
        let newActivity = Activity(
            title: trimmedTitle,
            description: trimmedDescription
        )
        activities.items.append(newActivity)
        dismiss()
    }
}

#Preview {
    AddActivityView(activities: Activities())
}

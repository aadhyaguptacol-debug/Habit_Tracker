import SwiftUI

/// Detail view for inspecting a habit and logging completions.
struct ActivityDetailView: View {
    let activity: Activity
    let activities: Activities

    private var currentActivity: Activity {
        activities.items.first { $0.id == activity.id } ?? activity
    }

    var body: some View {
        Form {
            Section("About") {
                Text(currentActivity.title)
                    .font(.title3.weight(.semibold))

                if currentActivity.description.isEmpty {
                    Text("No description provided.")
                        .foregroundStyle(.secondary)
                        .italic()
                } else {
                    Text(currentActivity.description)
                        .foregroundStyle(.secondary)
                }
            }

            Section("Progress") {
                LabeledContent {
                    Text("\(currentActivity.completionCount)")
                        .font(.title2.weight(.bold))
                        .monospacedDigit()
                        .foregroundStyle(currentActivity.completionCount > 0 ? .green : .primary)
                } label: {
                    Label("Total Completions", systemImage: "flame.fill")
                }
            }

            Section {
                Button {
                    logCompletion()
                } label: {
                    Label("Log Completion", systemImage: "checkmark.circle.fill")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 6)
                }
                .buttonStyle(.borderedProminent)
                .listRowInsets(EdgeInsets(top: 8, leading: 16, bottom: 8, trailing: 16))
                .listRowBackground(Color.clear)
            }
        }
        .navigationTitle(currentActivity.title)
        .navigationBarTitleDisplayMode(.inline)
    }

    private func logCompletion() {
        let target = currentActivity
        var updatedActivity = target
        updatedActivity.completionCount += 1

        if let index = activities.items.firstIndex(of: target) {
            activities.items[index] = updatedActivity
        }
    }
}

#Preview {
    let sample = Activity(
        title: "Daily Reading",
        description: "Read 20 pages of a non-fiction book.",
        completionCount: 3
    )
    let store = Activities()
    store.items = [sample]

    return NavigationStack {
        ActivityDetailView(activity: sample, activities: store)
    }
}

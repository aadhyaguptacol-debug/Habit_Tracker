import SwiftUI

/// Main screen displaying the user's saved activities and completion counts.
struct ContentView: View {
    @State private var activities = Activities()
    @State private var showingAddActivity = false

    var body: some View {
        NavigationStack {
            Group {
                if activities.items.isEmpty {
                    ContentUnavailableView {
                        Label("No Habits Yet", systemImage: "checklist")
                    } description: {
                        Text("Tap the + button to add a habit or activity you want to track.")
                    } actions: {
                        Button("Add Habit") {
                            showingAddActivity = true
                        }
                        .buttonStyle(.borderedProminent)
                    }
                } else {
                    List {
                        ForEach(activities.items) { activity in
                            NavigationLink {
                                ActivityDetailView(activity: activity, activities: activities)
                            } label: {
                                ActivityRowView(activity: activity)
                            }
                        }
                        .onDelete(perform: deleteActivities)
                    }
                }
            }
            .navigationTitle("Habit Tracker")
            .toolbar {
                if !activities.items.isEmpty {
                    ToolbarItem(placement: .topBarLeading) {
                        EditButton()
                    }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Add Habit", systemImage: "plus") {
                        showingAddActivity = true
                    }
                }
            }
            .sheet(isPresented: $showingAddActivity) {
                AddActivityView(activities: activities)
            }
        }
    }

    private func deleteActivities(at offsets: IndexSet) {
        activities.items.remove(atOffsets: offsets)
    }
}

private struct ActivityRowView: View {
    let activity: Activity

    var body: some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                Text(activity.title)
                    .font(.headline)

                if !activity.description.isEmpty {
                    Text(activity.description)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                }
            }

            Spacer()

            HStack(spacing: 4) {
                Image(systemName: activity.completionCount > 0 ? "checkmark.circle.fill" : "circle")
                    .foregroundStyle(activity.completionCount > 0 ? .green : .secondary)
                Text("\(activity.completionCount)")
                    .font(.subheadline.weight(.semibold))
                    .monospacedDigit()
                    .foregroundStyle(.secondary)
            }
            .accessibilityElement(children: .combine)
            .accessibilityLabel("\(activity.completionCount) completions")
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    ContentView()
}

Habit Tracker 🎯✅

A clean, intuitive iOS application built with SwiftUI to help users build positive routines, log daily progress, and stay consistent with their personal goals.

📱 About The Project

Habit Tracker is a productivity-focused iOS app designed to make building and maintaining daily habits effortless. Users can create custom habits with personalized descriptions, track their completion streaks with a single tap, and monitor their overall progress over time.

This project showcases core SwiftUI development patterns, including multi-screen navigation (NavigationStack), state management (@Observable / @State), modal sheet presentation for adding new activities, and persistent local storage using UserDefaults and Codable.

🛠️ Built With

SwiftUI — Declarative UI framework for building responsive, modern iOS interfaces.

Swift — Core programming language used for business logic and data modeling.

Foundation (UserDefaults & Codable) — Seamless local persistence so habit progress is saved across app launches.

Xcode / iOS SDK — Primary development and testing environment.

Git & GitHub — Version control and repository hosting.

✨ Features

Custom Habit Creation: Add new habits with custom titles and detailed descriptions via an interactive modal sheet.

Completion Counter: Easily increment completion counts to track streaks and consistency over time.

Detailed Activity View: Tap any habit to view its full description and update completion progress.

Visual Progress Cues: Dynamic badges and color-coded indicators that highlight completion milestones.

Persistent Storage: Automatically saves and loads all habits and completion counts locally on the device.

Swipe-to-Delete: Remove completed or unwanted habits smoothly using native iOS list gestures.


📂 Project Structure

Habit_Tracker/
├── Habit_TrackerApp.swift  # Application entry point
├── ContentView.swift       # Main dashboard listing active habits
├── AddActivityView.swift   # Modal view for creating new habits
├── ActivityDetailView.swift# Detail screen for viewing and incrementing progress
└── Activity.swift          # Data model conforming to Identifiable & Codable


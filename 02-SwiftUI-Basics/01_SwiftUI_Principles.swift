//
//  01-SwiftUI-Principles.swift
//  02-SwiftUI-Basics
//
//  Created by Aakash Madhavlal Gupta on 18/01/26.
//

import SwiftUI

/// A view that demonstrates the fundamental principles of SwiftUI.
///
/// This view serves as a container for examples illustrating the core concepts
/// that underpin the SwiftUI framework. By navigating through the different
/// principle demonstrations, you can gain a deeper understanding of how SwiftUI
/// works and how to build efficient and effective user interfaces.
///
/// ## Topics
///
/// ### Principles
/// - ``StateExample``
/// - ``Lightweight``
/// - ``ProfileView``
/// - ``ParentView``
///
struct _1_SwiftUI_Principles: View {
    var body: some View {
        ParentView()
    }
}

#Preview {
    _1_SwiftUI_Principles()
}


// Priciple 1: Views are the function of the state
// UI - f(State)
// When state changes, UI changes automatically

/// A view demonstrating that the UI is a function of the state.
///
/// In SwiftUI, the user interface is a direct reflection of the application's
/// state. When the state changes, SwiftUI automatically updates the view
/// hierarchy to match the new state. This declarative approach simplifies UI
/// development and reduces the chances of bugs.
///
/// In this example, the `name` property is the state. The `TextField` updates
/// the `name` property, and the `Text` view automatically updates to display
/// the new name.
struct StateExample: View {
    /// The name of the user, which is the state for this view.
    @State private var name = ""  // State
    
    var body: some View {
        // UI derived from state
        VStack {
            TextField("Name", text: $name)
            Text("Hello, \(name.isEmpty ? "World" : name)!")
        }
    }
}


// Principle 2: Views are structs - value types
// - Lightweight, no reference counting
// - Created and destroyed frequently
// - Don't store state in the struct itself

/// A view demonstrating that views are lightweight value types (structs).
///
/// Views in SwiftUI are structs, which are value types. This means they are
/// cheap to create and destroy, and they are passed by value, not by
/// reference. This design choice has several advantages:
///
/// - **Performance:** Since views are lightweight, SwiftUI can create and
///   destroy them frequently without significant performance overhead.
/// - **Predictability:** Because views are value types, they don't have
///   complex life cycles or reference counting to worry about.
/// - **State Management:** State should not be stored directly in the view
///   struct. Instead, use property wrappers like `@State` to manage state
///   separately from the view.
struct Lightweight: View {
    // DON'T do this - view is recreated on every update
    // var items: [String] = []
    
    /// The list of items, which is the state for this view.
    @State private var items: [String] = []
    
    var body: some View {
        List(items, id: \.self) {
            Text($0)
        }
    }
}


// Principle 3: Composition over inheritance
// Build complex UIs by combining simple views

/// A view that displays a user's profile header.
///
/// This view is a simple example of composition, where a more complex view is
/// built by combining smaller, reusable views.
struct ProfileHeader: View {
    /// The name of the user.
    let name: String
    /// The URL of the user's profile image.
    let imageURL: URL?
    
    var body: some View {
        HStack {
            AsyncImage(url: imageURL)
                .frame(width: 50, height: 50)
                .clipShape(.circle)
            
            Text(name)
                .font(.headline)
        }
    }
}

/// A view that displays a user's profile statistics.
///
/// This view is another example of composition, where a more complex view is
/// built by combining smaller, reusable views.
struct ProfileStats: View {
    /// The number of posts the user has made.
    let posts: Int
    /// The number of followers the user has.
    let followers: Int
    
    var body: some View {
        HStack(spacing: 40) {
            StatItem(title: "Posts", value: posts)
            StatItem(title: "Followers", value: followers)
        }
    }
}

/// A view that displays a single statistic.
///
/// This is a simple, reusable view that can be used to display a title and a
/// value.
struct StatItem: View {
    /// The title of the statistic.
    let title: String
    /// The value of the statistic.
    let value: Int
    
    var body: some View {
        VStack {
            Text("\(value)")
                .font(.title2.bold())
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }
}

/// A view that displays a user's full profile.
///
/// This view is composed of smaller, reusable views to create a more complex
/// user interface. This is a key principle of SwiftUI development.
struct ProfileView: View {
    var body: some View {
        VStack(spacing: 20) {
            ProfileHeader(name: "Aakash", imageURL: nil)
            ProfileStats(posts: 42, followers: 1200)
        }
    }
}


// Principle 4: Single source of truth
// State should live in ONE place, passed down as needed

/// A view demonstrating the single source of truth principle.
///
/// In SwiftUI, it's important to have a single source of truth for your data.
/// This means that each piece of state should have a single owner, and that
/// state should be passed down to child views as needed. This makes your code
...
HIDDEN: content may be truncated. To show the full content, re-run the command with the --dangerously-show-full-output flag.
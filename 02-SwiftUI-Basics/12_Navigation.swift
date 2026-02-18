//
//  12_Navigation.swift
//  02-SwiftUI-Basics
//
//  Created by Aakash Madhavlal Gupta on 31/01/26.
//

import SwiftUI

/// A view that demonstrates the various navigation techniques in SwiftUI.
///
/// This file provides a comprehensive overview of how to use `NavigationStack`
/// and `TabView` to create navigation flows in your app. It covers the
/// following topics:
///
/// - Basic navigation with `NavigationLink`.
/// - Programmatic navigation with `NavigationPath`.
/// - Data-driven navigation with custom data models.
/// - Deep linking and restoring navigation state.
/// - The basics of `TabView` and how to create tabbed interfaces.
/// - Programmatic tab selection.
/// - How to add badges to tab items.
/// - How to create a page-style `TabView`.
/// - How to customize the navigation bar and toolbar.
///
/// ## Topics
///
/// ### NavigationStack
/// - ``BasicNavigation``
/// - ``ProgrammaticNavigation``
/// - ``DataDrivenNavigation``
/// - ``DeeplinkNavigation``
///
/// ### TabView
/// - ``BasicTabView``
/// - ``ProgrammaticTabs``
/// - ``BadgeTabView``
/// - ``PageTabView``
///
/// ### Toolbar
/// - ``NavigationBarCustomization``
/// - ``ToolbarPlacements``
/// - ``ToolbarGroups``
///
struct _2_Navigation: View {
    var body: some View {
        ToolbarGroups()
    }
}

#Preview {
    _2_Navigation()
}

/// A view that demonstrates basic navigation with `NavigationStack` and
/// `NavigationLink`.
///
/// A `NavigationStack` is a view that provides a navigation interface. You can
/// use `NavigationLink` to create a link to another view.
struct BasicNavigation: View {
    var body: some View {
        NavigationStack {
            List {
                NavigationLink("Go to detail view") {
                    Text("Detail View")
                }
                
                NavigationLink {
                    Text("Another detail view")
                } label: {
                    HStack {
                        Image(systemName: "star")
                        Text("Custom Label")
                    }
                }
            }
            .navigationTitle("Home")
        }
    }
}


/// A view that demonstrates programmatic navigation with `NavigationPath`.
///
/// You can use a `NavigationPath` to programmatically control the navigation
/// stack. You can append values to the path to push new views onto the stack,

struct ProgrammaticNavigation: View {
    /// The current navigation path.
    @State private var path = NavigationPath()
    
    var body: some View {
        NavigationStack(path: $path) {
            VStack(spacing: 20) {
                Button("Go to string detail") {
                    path.append("Hello")
                }
                
                Button("Go to int detail") {
                    path.append(42)
                }
                
                Button("Go to multiple") {
                    path.append("First")
                    path.append("Second")
                    path.append(100)
                }
            }
            .navigationTitle("Home")
            .navigationDestination(for: String.self) { value in
                Text(value)
                    .navigationTitle("String Detail")
            }
            .navigationDestination(for: Int.self) { value in
                Text("\(value)")
                    .navigationTitle("Int Detail")
            }
        }
    }
}


/// A data model that is identifiable and hashable.
struct Item_2: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let description: String
}

/// A view that demonstrates data-driven navigation with custom data models.
///
/// You can use the `navigationDestination(for:destination:)` modifier to
/// specify the destination view for a specific data type.
struct DataDrivenNavigation: View {
    /// The current navigation path.
    @State private var path = NavigationPath()
    
    /// The items to display in the list.
    let items = [
        Item_2(name: "Apple", description: "A red fruit"),
        Item_2(name: "Banana", description: "A yellow fruit"),
        Item_2(name: "Cherry", description: "A small red fruit")
    ]
    
    var body: some View {
        NavigationStack(path: $path) {
            List(items) { item in
                NavigationLink(value: item) {
                    Text(item.name)
                }
            }
            .navigationTitle("Items")
            .navigationDestination(for: Item_2.self) { item in
                ItemDetailView(item: item)
            }
            .toolbar {
                Button("Pop all") {
                    path = NavigationPath()
                }
            }
        }
    }
}

/// A view that displays the details of an item.
struct ItemDetailView: View {
    /// The item to display.
    var item: Item_2
    
    var body: some View {
        VStack {
            Text(item.name)
                .font(.largeTitle)
            Text(item.description)
        }
        .navigationTitle(item.name)
    }
}


/// A view that demonstrates how to handle deep links and restore navigation
/// state.
///
/// You can use the `onOpenURL` modifier to handle deep links. You can then
/// parse the URL and update the navigation path to restore the navigation
/// state.
struct DeeplinkNavigation: View {
    /// The current navigation path.
    @State private var path: [String] = []
    
    var body: some View {
        NavigationStack(path: $path) {
            List {
                NavigationLink("Level 1", value: "Level 1")
            }
            .navigationTitle("Root")
            .navigationDestination(for: String.self) { value in
                List {
                    NavigationLink("\(value) -> Next", value: "\(value) -> Next")
                }
                .navigationTitle(value)
            }
            .onOpenURL { url in
                // Handle deep link
                // myapp://navigate/level1/level2/level3
                let components = url.pathComponents.dropFirst()
                path = Array(components)
            }
        }
    }
}


// TabView
// Basic TabView

/// A view that demonstrates the basic usage of `TabView`.
///
/// A `TabView` is a view that displays a tab bar at the bottom of the screen.
/// You can use it to switch between different views in your app.
struct BasicTabView: View {
    var body: some View {
        TabView {
            Text("Home View")
                .tabItem {
                    Label("Home", systemImage: "house")
                }
                .tag(0)
            
            Text("Search View")
...
HIDDEN: content may be truncated. To show the full content, re-run the command with the --dangerously-show-full-output flag.
//
//  03_State_Management.swift
//  02-SwiftUI-Basics
//
//  Created by Aakash Madhavlal Gupta on 18/01/26.
//

import SwiftUI
import Observation
import Combine

/// A view that provides a comprehensive overview of state management in SwiftUI.
///
/// This file contains examples and explanations of the various property
/// wrappers and techniques used to manage state in SwiftUI. It covers the
/// following topics:
///
/// - `@State`: For simple, view-private state.
/// - `@Binding`: For creating a two-way connection to state owned elsewhere.
/// - `@Observable`: The modern way to handle complex objects (iOS 17+).
/// - `@Environment`: For reading values from the environment.
/// - `@AppStorage` and `@SceneStorage`: For persisting state.
/// - Legacy `ObservableObject`: For backward compatibility.
///
/// Understanding these tools is crucial for building robust and scalable
/// SwiftUI applications.
///
/// ## Topics
///
/// ### Local State
/// - ``StateExmapleView``
/// - ``BadStateInit``
/// - ``GoodStateInit``
///
/// ### Shared State
/// - ``ParentWithBinding``
/// - ``ManualBindingExample``
/// - ``CustomBindingExample``
///
/// ### Observable Objects
/// - ``SettingsView``
/// - ``CartView``
/// - ``OwnerView``
/// - ``LegacyRootView``
///
/// ### Environment
/// - ``EnvironmentExample``
/// - ``ThemedButtonUsage``
/// - ``ProfileView_2``
///
/// ### Storage
/// - ``AppStorageExample``
/// - ``SceneStorageExample``
/// - ``ThemeStorageExample``
///
struct _3_State_Management: View {
    var body: some View {
        ThemedButtonUsage()
    }
}

#Preview {
    _3_State_Management()
}


// @State - View-Local State
// @State is for simple, view-private state
// SwiftUI manages the storage

/// A view demonstrating the use of `@State` for view-local state.
///
/// `@State` is a property wrapper that allows you to manage simple,
/// view-private state. SwiftUI manages the storage for `@State` properties
/// and automatically updates the view when the value changes.
///
/// ### Rules for `@State`:
/// 1. Always mark as `private`.
/// 2. Initialize with a default value.
/// 3. Use for simple value types (e.g., `Int`, `String`, `Bool`).
/// 4. Don't initialize from properties passed into the view's initializer.
///    Use `.onAppear` or `.task` instead.
struct StateExmapleView: View {
    /// The current count, managed by `@State`.
    @State private var count = 0
    /// The user's name, managed by `@State`.
    @State private var name = ""
    /// A boolean flag, managed by `@State`.
    @State private var isOn = false
    
    var body: some View {
        VStack(spacing: 20) {
            // Reading state
            Text("Count \(count)")
            
            // Modifying state
            Button("Increment") {
                count += 1
            }
            
            // Two-way binding with $
            TextField("Name: ", text: $name)
            Toggle("Enabled", isOn: $isOn)
        }
    }
}


// How @State works internally (simplified)
// SwiftUI stores the value outside the struct
// The struct just holds a reference to that storage

// @State rules:
// 1. Always mark as private
// 2. Initialize with a value
// 3. Use for simple value types
// 4. Don't initialize from props (use .onAppear instead)



/// A view demonstrating an incorrect way to initialize `@State`.
///
/// You should not initialize a `@State` property directly from a value passed
/// into the view's initializer. This is because the initializer is only called
/// once, when the view is first created. If the parent view's state changes,
/// the `initialValue` will change, but the `@State` property will not be
/// updated.
struct BadStateInit: View {
    /// The initial value for the count.
    let initialValue: Int
    /// The count, which is incorrectly initialized.
    @State private var count: Int
    
    init(initialValue: Int) {
        self.initialValue = initialValue
        _count = State(initialValue: initialValue)
    }
    
    var body: some View {
        Text("Count: \(count)")
    }
}


/// A view demonstrating the correct way to initialize `@State` from a property.
///
/// To initialize a `@State` property from a value passed into the view, use
/// the `.onAppear` or `.task` modifier. This ensures that the `@State`
/// property is updated whenever the view appears or the associated task is

struct GoodStateInit: View {
    /// The initial value for the count.
    let initialValue: Int
    /// The count, which is correctly initialized in `.onAppear`.
    @State private var count = 0
    
    var body: some View {
        Text("Count: \(count)")
            .onAppear {
                count = initialValue
            }
    }
}

/// A view demonstrating a better approach when you don't need to modify the
/// value.
///
/// If you don't need to modify the value within the view, you don't need to
/// use `@State`. You can simply use the property directly.
struct BetterApproach: View {
    /// The value to display.
    let value: Int
    
    var body: some View {
        Text("Value: \(value)")
    }
}
// THE END


// @Binding - Two-Way Connection
// @Binding creates a two-way connection to state owned elsewhere
// Child can read AND write parent's state

/// A view demonstrating the use of `@Binding` to create a two-way connection
/// to state owned by a parent view.
///
/// In this example, `ParentWithBinding` owns the `isPlaying` and `volume`
/// state. It passes bindings to these properties to the `PlayButton` and
/// `VolumeSlider` child views, allowing them to read and modify the parent's
...
HIDDEN: content may be truncated. To show the full content, re-run the command with the --dangerously-show-full-output flag.
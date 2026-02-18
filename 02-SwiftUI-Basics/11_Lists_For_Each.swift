//
//  11_Lists_For_Each.swift
//  02-SwiftUI-Basics
//
//  Created by Aakash Madhavlal Gupta on 23/01/26.
//

import SwiftUI

/// A view that demonstrates the use of `ForEach` and `List` for displaying
/// collections of data.
///
/// This file provides a comprehensive overview of how to use `ForEach` and
/// `List` to create dynamic and interactive lists. It covers the following
/// topics:
///
/// - The basics of `ForEach` and how to use it with identifiable data.
/// - The different ways to create lists, including with static and dynamic
///   content.
/// - How to use sections to group items in a list.
/// - The various list styles available in SwiftUI.
/// - How to add editing capabilities to a list, including deleting and moving
///   items.
/// - How to add swipe actions to list rows.
/// - How to handle selection in a list.
/// - How to customize the appearance of list rows.
/// - How to add search functionality to a list.
///
/// ## Topics
///
/// ### ForEach
/// - ``ForEachIdentifiable``
/// - ``ForEachWithId``
/// - ``ForEachCustomId``
/// - ``ForEachIndices``
/// - ``ForEachWithRange``
///
/// ### List
/// - ``BasicList``
/// - ``ListWithStatic``
/// - ``SectionedList``
/// - ``ListStylesExample``
/// - ``EditableList``
/// - ``SwipeActionsList``
/// - ``SelectableList``
/// - ``CustomRowList``
/// - ``NavigationList``
/// - ``SearchableList``
/// - ``SearchWithSuggestion``
/// - ``SearchWithScope``
///
struct _1_Lists_For_Each: View {
    var body: some View {
        SearchWithScope()
    }
}

#Preview {
    _1_Lists_For_Each()
}

// ForEach Basics
// ForEach requires identifiable data


/// A data structure that conforms to the `Identifiable` protocol.
///
/// The `Identifiable` protocol requires a property named `id` that uniquely
/// identifies the object.
struct Item: Identifiable {
    let id = UUID()
    var name: String
}

/// A view that demonstrates how to use `ForEach` with data that conforms to
/// the `Identifiable` protocol.
struct ForEachIdentifiable: View {
    /// The items to display in the list.
    let items = [
        Item(name: "Apple"),
        Item(name: "Banana"),
        Item(name: "Cherry"),
    ]
    
    var body: some View {
        VStack {
            ForEach(items) { item in
                Text(item.name)
            }
        }
    }
}


/// A view that demonstrates how to use `ForEach` with an explicit `id`
/// parameter.
///
/// If your data does not conform to the `Identifiable` protocol, you can use
/// the `id` parameter to specify a key path to a property that uniquely
/// identifies each item.
struct ForEachWithId: View {
    /// The names to display in the list.
    let names = ["Alice", "Bob", "Charlie"]
    
    var body: some View {
        VStack {
            ForEach(names, id: \.self) { name in
                Text(name)
            }
        }
    }
}


/// A data structure that does not conform to the `Identifiable` protocol.
struct Person {
    let ssn: String
    let name: String
}

/// A view that demonstrates how to use `ForEach` with a custom key path for
/// the `id` parameter.
struct ForEachCustomId: View {
    /// The people to display in the list.
    let people = [
            Person(ssn: "123", name: "Alice"),
            Person(ssn: "456", name: "Bob")
        ]
    
    var body: some View {
        VStack {
            ForEach(people, id: \.ssn) { person in
                Text(person.name)
            }
        }
    }
}


/// A view that demonstrates how to use `ForEach` with indices.
///
/// You can use the `enumerated()` method to get the index and value of each
/// item in a collection.
struct ForEachIndices: View {
    /// The items to display in the list.
    @State private var items = ["A", "B", "C"]
    
    var body: some View {
        VStack {
            ForEach(Array(items.enumerated()), id: \.offset) { index, item in
                HStack {
                    Text("\(index):")
                    TextField("Item", text: $items[index])
                }
            }
        }
    }
}

/// A view that demonstrates how to use `ForEach` with a range.
///
/// You can use a range to create a `ForEach` that iterates over a sequence of
/// numbers.
struct ForEachWithRange: View {
    var body: some View {
        VStack {
            ForEach(0..<10) { index in
                Text("\(index):")
            }
            
            // Named range
             ForEach(1...10, id: \.self) { number in
                 Text("Number \(number)")
             }
        }
    }
}


// List
// Basic List

/// A view that demonstrates the basic usage of `List`.
///
/// A `List` is a view that displays a collection of data in a single column.
/// You can create a list by passing a collection of data to the `List`
/// initializer.
struct BasicList: View {
    /// The items to display in the list.
    let items = ["Apple", "Banana", "Cherry", "Date", "Elderberry"]
    
    var body: some View {
        List(items, id: \.self) { item in
            Text(item)
        }
    }
}


/// A view that demonstrates how to create a list with static content.
///
/// You can create a list with static content by placing the views directly
/// inside the `List`.
struct ListWithStatic: View {
    var body: some View {
        List {
            Text("Static Item 1")
            Text("Static Item 2")
            Text("Static Item 3")
        }
    }
}


/// A view that demonstrates how to use sections to group items in a list.
///
/// You can use the `Section` view to group items in a list. You can provide a
/// header and footer for each section.
struct SectionedList: View {
    var body: some View {
        List {
            Section("Fruits") {
                Text("Apple")
                Text("Banana")
...
HIDDEN: content may be truncated. To show the full content, re-run the command with the --dangerously-show-full-output flag.
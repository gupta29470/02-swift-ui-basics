//
//  18_Data_Flow_Patterns.swift
//  02-SwiftUI-Basics
//
//  Created by Aakash Madhavlal Gupta on 15/02/26.
//

import SwiftUI

/// A view that demonstrates different data flow patterns in SwiftUI.
///
/// This file provides examples of two common data flow patterns:
///
/// - **Unidirectional Data Flow:** State is owned by a single source of truth
///   and flows down to child views. Child views communicate changes back up to
///   the source of truth.
/// - **ViewModel Pattern:** A dedicated view model object manages the state
///   and business logic for a view.
///
/// ## Topics
///
/// ### Unidirectional Data Flow
/// - ``RootView``
///
/// ### ViewModel Pattern
/// - ``ItemsView``
///
struct _8_Data_Flow_Patterns: View {
    var body: some View {
        RootView()
    }
}

#Preview {
    _8_Data_Flow_Patterns()
}


/// The state of the application.
@Observable
class AppState {
    /// The current user.
    var user: User_5?
    /// The list of items.
    var items: [Item_5] = []
    /// A boolean that indicates whether the app is loading data.
    var isLoading = false
}

/// A data structure that represents a user.
struct User_5 {
    var name: String
    var email: String
}

/// A data structure that represents an item.
struct Item_5: Identifiable {
    let id = UUID()
    var name: String
    var isCompleted: Bool
}

/// The root view of the application, which owns the `AppState`.
struct RootView: View {
    /// The state of the application.
    @State private var appState = AppState()
    
    var body: some View {
        NavigationStack {
            ContentView_3(appState: appState)
        }
    }
}

/// The main content view of the application.
struct ContentView_3: View {
    /// The state of the application.
    var appState: AppState
    
    var body: some View {
        List {
            Section("User") {
                if let user = appState.user {
                    UserRow(user: user)
                } else {
                    Button("Login") {
                        appState.user = User_5(name: "Aakash", email: "a1@gmail.com")
                        appState.items = [
                            Item_5(name: "A", isCompleted: false),
                            Item_5(name: "B", isCompleted: true),
                            Item_5(name: "C", isCompleted: false),
                            Item_5(name: "D", isCompleted: true),
                            Item_5(name: "E", isCompleted: false)
                        ]
                    }
                }
            }
            
            Section("Items") {
                ForEach(appState.items) { item in
                    ItemRow(item: item) { updatedItem in
                        if let index = appState.items.firstIndex(where: {$0.id == updatedItem.id}) {
                            appState.items[index] = updatedItem
                        }
                    }
                }
            }
        }
    }
}


/// A view that displays a user's information.
struct UserRow: View {
    /// The user to display.
    let user: User_5
    
    var body: some View {
        VStack(alignment: .leading) {
            Text(user.name)
            Text(user.email)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }
}


/// A view that displays an item in the list.
struct ItemRow: View {
    /// The item to display.
    let item: Item_5
    /// A closure that is called when the item is updated.
    let onUpdate: (Item_5) -> Void
    
    var body: some View {
        HStack {
            Text(item.name)
            Spacer()
            Image(systemName: item.isCompleted ? "checkmark.circle.fill" : "circle")
                .onTapGesture {
                    var updated = item
                    updated.isCompleted.toggle()
                    onUpdate(updated)
                }
        }
    }
}


/// A view model that manages the state and business logic for the `ItemsView`.
@available(iOS 17.0, *)
@Observable
class ItemsViewModel {
    // State
    /// The list of items.
    private(set) var items: [Item] = []
    /// A boolean that indicates whether the view is loading data.
    private(set) var isLoading = false
    /// The current error.
    private(set) var error: Error?
    
    // Dependencies
    /// The repository that is used to fetch and save items.
    private let repository: ItemRepository
    
    /// Creates a new items view model.
    ///
    /// - Parameter repository: The repository to use.
    init(repository: ItemRepository = ItemRepository()) {
        self.repository = repository
    }
    
    // Actions
    /// Loads the items from the repository.
    func loadItems() async {
        isLoading = true
        error = nil
        
        do {
            items = try await repository.fetchItems()
        } catch {
            self.error = error
        }
        
        isLoading = false
    }
    
    /// Adds a new item to the repository.
    ///
    /// - Parameter name: The name of the new item.
    func addItem(name: String) async {
        let newItem = Item(name: name, isCompleted: false)
        items.append(newItem)
        
        do {
            try await repository.save(newItem)
        } catch {
            items.removeLast()
            self.error = error
        }
    }
    
    /// Toggles the completion state of an item.
    ///
    /// - Parameter item: The item to toggle.
    func toggleItem(_ item: Item) async {
        guard let index = items.firstIndex(where: { $0.id == item.id }) else { return }
        
        var mutableItem = items[index]
        mutableItem.name = "Updated"
        items[index] = mutableItem
        
        do {
            try await repository.update(items[index])
        } catch {
            var mutableItem = items[index]
            mutableItem.name = "Updated"
            items[index] = mutableItem
            self.error = error
        }
    }
    
    /// Deletes an item from the repository.
    ///
    /// - Parameter item: The item to delete.
    func deleteItem(_ item: Item) async {
        guard let index = items.firstIndex(where: { $0.id == item.id }) else { return }
        
        let deleted = items.remove(at: index)
        
        do {
            try await repository.delete(deleted)
        } catch {
            items.insert(deleted, at: index)
            self.error = error
        }
    }
}

/// A repository that is used to fetch and save items.
class ItemRepository {
    /// Fetches the items from the repository.
    ///
    /// - Returns: An array of items.
    func fetchItems() async throws -> [Item] {
        // Simulate network delay
        try await Task.sleep(nanoseconds: 1_000_000_000)
        return [
            Item(name: "Buy groceries"),
            Item(name: "Call mom"),
            Item(name: "Finish project")
        ]
    }
    
    /// Saves an item to the repository.
    ///
    /// - Parameter item: The item to save.
    func save(_ item: Item) async throws { }
    /// Updates an item in the repository.
    ///
    /// - Parameter item: The item to update.
    func update(_ item: Item) async throws { }
    /// Deletes an item from the repository.
    ///
    /// - Parameter item: The item to delete.
    func delete(_ item: Item) async throws { }
}

/// A view that displays a list of items and allows the user to add, edit,
/// and delete them.
@available(iOS 17.0, *)
struct ItemsView: View {
    /// The view model that manages the state of the view.
    @State private var viewModel = ItemsViewModel()
    /// The name of the new item.
    @State private var newItemName = ""
    /// A boolean that indicates whether the add item sheet is shown.
    @State private var showAddSheet = false
    
    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading && viewModel.items.isEmpty {
                    ProgressView("Loading...")
                } else {
                    List {
                        ForEach(viewModel.items) { item in
                            ItemRowView(item: item) {
                                Task { await viewModel.toggleItem(item) }
                            }
                            .swipeActions {
                                Button(role: .destructive) {
                                    Task { await viewModel.deleteItem(item) }
                                } label: {
                                    Label("Delete", systemImage: "trash")
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("Items")
            .toolbar {
                Button {
                    showAddSheet = true
                } label: {
                    Image(systemName: "plus")
                }
            }
            .refreshable {
                await viewModel.loadItems()
            }
            .task {
                await viewModel.loadItems()
            }
            .alert("Error", isPresented: .constant(viewModel.error != nil)) {
                Button("OK") { }
            } message: {
                Text(viewModel.error?.localizedDescription ?? "Unknown error")
            }
            .sheet(isPresented: $showAddSheet) {
                AddItemSheet(name: $newItemName) {
                    Task {
                        await viewModel.addItem(name: newItemName)
                        newItemName = ""
                        showAddSheet = false
                    }
                }
            }
        }
    }
}

/// A view that displays a single item in the list.
struct ItemRowView: View {
    /// The item to display.
    let item: Item
    /// A closure that is called when the item is toggled.
    let onToggle: () -> Void
    
    var body: some View {
        HStack {
            Text(item.name)
            Spacer()
            Button {
                onToggle()
            } label: {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundStyle(.gray)
            }
        }
    }
}

/// A view that allows the user to add a new item.
struct AddItemSheet: View {
    /// The name of the new item.
    @Binding var name: String
    /// A closure that is called when the user taps the Add button.
    let onAdd: () -> Void
    /// The presentation mode of the sheet.
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationStack {
            Form {
                TextField("Item name", text: $name)
            }
            .navigationTitle("New Item")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Add") { onAdd() }
                        .disabled(name.isEmpty)
                }
            }
        }
        .presentationDetents([.medium])
    }
}

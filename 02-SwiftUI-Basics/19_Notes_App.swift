//
//  19_Notes_App.swift
//  02-SwiftUI-Basics
//
//  Created by Aakash Madhavlal Gupta on 15/02/26.
//

import SwiftUI

/// A view that contains the entry point for the Notes app.
///
/// This file contains the complete source code for a simple notes application.
/// It demonstrates how to use a view model to manage the state of the app,
/// how to create custom views for displaying and editing notes, and how to
/// persist data using `UserDefaults`.
///
/// ## Topics
///
/// ### App Structure
/// - ``NotesApp``
///
/// ### Model
/// - ``Note``
///
/// ### ViewModel
/// - ``NotesViewModel``
///
/// ### Views
/// - ``NotesListView``
/// - ``NoteRowView``
/// - ``NoteDetailView``
/// - ``AddNoteView``
///
struct _9_Notes_App: View {
    var body: some View {
        NotesApp()
    }
}

#Preview {
    _9_Notes_App()
}

// MARK: - Models
/// A data structure that represents a note.
struct Note: Identifiable, Codable {
    /// The unique identifier of the note.
    var id = UUID()
    /// The title of the note.
    var title: String
    /// The content of the note.
    var content: String
    /// The tags associated with the note.
    var tags: [String]
    /// The date the note was created.
    var createdAt: Date
    /// The date the note was last updated.
    var updatedAt: Date
    /// A boolean that indicates whether the note is a favorite.
    var isFavorite: Bool
    
    /// Creates a new note.
    ///
    /// - Parameters:
    ///   - title: The title of the note.
    ///   - content: The content of the note.
    ///   - tags: The tags associated with the note.
    ///   - isFavorite: A boolean that indicates whether the note is a
    ///     favorite.
    init(
        title: String,
        content: String = "",
        tags: [String] = [],
        isFavorite: Bool = false
    ) {
        self.id = UUID()
        self.title = title
        self.content = content
        self.tags = tags
        self.createdAt = Date()
        self.updatedAt = Date()
        self.isFavorite = isFavorite
    }
}


// MARK: - ViewModel
/// A view model that manages the state and business logic for the Notes app.
@Observable
class NotesViewModel {
    /// The list of notes.
    var notes: [Note] = []
    /// The current search text.
    var searchText = ""
    /// The currently selected tag.
    var selectedTag: String?
    /// The current sort order.
    var sortOrder: SortOrder = .updatedNewest
    
    /// The available sort orders.
    enum SortOrder: String, CaseIterable {
        case updatedNewest = "Updated (Newest)"
        case updateOldest = "Updated (Oldest)"
        case titleAZ = "Title (A-Z)"
        case titleZA = "Title (Z-A)"
    }
    
    /// The filtered list of notes.
    var filteredNotes: [Note] {
         var result = notes
        
        // Filter by tag
        if let tag = selectedTag {
            result = result.filter {$0.tags.contains(tag)}
        }
        
        if !searchText.isEmpty {
            result = result.filter { note in
                note.title.localizedCaseInsensitiveContains(searchText) ||
                note.content.localizedCaseInsensitiveContains(searchText)
            }
        }
        
        // Sort
        switch sortOrder {
        case .updatedNewest:
            result.sort {$0.updatedAt > $1.updatedAt}
        case .updateOldest:
            result.sort {$0.updatedAt < $1.updatedAt}
        case .titleAZ:
            result.sort {$0.title.localizedCaseInsensitiveCompare($1.title) == .orderedAscending}
        case .titleZA:
            result.sort {$0.title.localizedCaseInsensitiveCompare($1.title) == .orderedDescending}
        }
        
        return result
    }
    
    /// A list of all the unique tags.
    var allTags: [String] {
        Array(Set(notes.flatMap {$0.tags})).sorted()
    }
    
    /// A list of all the favorite notes.
    var favoriteNotes: [Note] {
        notes.filter {$0.isFavorite}
    }
    
    /// Adds a new note.
    ///
    /// - Parameters:
    ///   - title: The title of the note.
    ///   - content: The content of the note.
    ///   - tags: The tags associated with the note.
    func addNote(title: String, content: String = "", tags: [String] = []) {
        let note = Note(title: title, content: content, tags: tags)
        notes.append(note)
        save()
    }
    
    /// Updates an existing note.
    ///
    /// - Parameter note: The note to update.
    func updateNote(_ note: Note) {
        if let index = notes.firstIndex(where: {$0.id == note.id}) {
            var updatedNote = note
            updatedNote.updatedAt = Date()
            notes[index] = updatedNote
            save()
        }
    }
    
    /// Deletes a note.
    ///
    /// - Parameter note: The note to delete.
    func deleteNote(_ note: Note) {
        notes.removeAll {$0.id == note.id}
    }
    
    /// Toggles the favorite state of a note.
    ///
    /// - Parameter note: The note to toggle.
    func toggleFavorite(_ note: Note) {
        if let index = notes.firstIndex(where: {$0.id == note.id}) {
            notes[index].isFavorite.toggle()
            notes[index].updatedAt = Date()
            save()
        }
    }
    
    // Persistence
    /// The key used to save the notes to `UserDefaults`.
    private let saveKey = "SavedNotes"
    
    /// Creates a new notes view model.
    init() {
        load()
    }
    
    /// Saves the notes to `UserDefaults`.
    private func save() {
        if let encoded = try? JSONEncoder().encode(notes) {
            UserDefaults.standard.set(encoded, forKey: saveKey)
        }
    }
    
    /// Loads the notes from `UserDefaults`.
    private func load() {
        if let data = UserDefaults.standard.data(forKey: saveKey),
           let decoded = try? JSONDecoder().decode([Note].self, from: data) {
            notes = decoded
        } else {
            // Sample data
            notes = [
                Note(title: "iOS Learning", content: "Started SwiftUI fundamentals", tags: ["ios", "learning"]),
                Note(title: "Project Ideas", content: "AI Notes app with semantic search", tags: ["ios", "ai"]),
                Note(title: "Quick Note", content: "Remember to review animations", tags: ["ios"])
            ]
        }
    }
}


// MARK: - Main App
/// The main view of the Notes app.
struct NotesApp: View {
    /// The view model that manages the state of the app.
    @State private var viewModel = NotesViewModel()
    
    var body: some View {
        NotesListView(viewModel: viewModel)
    }
}

// MARK: - Notes List View
/// A view that displays a list of notes.
struct NotesListView: View {
    /// The view model that manages the state of the view.
    @Bindable var viewModel: NotesViewModel
    /// A boolean that indicates whether the add note sheet is shown.
    @State private var showingAddNote = false
    /// A boolean that indicates whether the filters sheet is shown.
    @State private var showingFilters = false
    
    var body: some View {
        NavigationStack {
            Group {
                if viewModel.filteredNotes.isEmpty {
                    ContentUnavailableView {
                        Label("No notes", systemImage: "note.text")
                    } description: {
                        Text("Create a note to get started")
                    } actions: {
                        Button("Create Note") {
                            showingAddNote = true
                        }
                        .buttonStyle(.borderedProminent)
                    }
                } else {
                    List {
                        ForEach(viewModel.filteredNotes) { note in
                            NavigationLink {
                                NoteDetailView(note: note, viewModel: viewModel)
                            } label: {
                                NoteRowView(note: note)
                            }
                            .swipeActions(edge: .trailing) {
                                Button(role: .destructive) {
                                    viewModel.deleteNote(note)
                                } label: {
                                    Label("Delete", systemImage: "trash")
                                }
                            }
                            .swipeActions(edge: .leading) {
                                Button {
                                    viewModel.toggleFavorite(note)
                                } label: {
                                    Label(
                                        note.isFavorite ? "Unfavorite" : "Favorite",
                                        systemImage: note.isFavorite ? "star.slash" : "star"
                                    )
                                }
                                .tint(.yellow)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Notes")
            .searchable(text: $viewModel.searchText, prompt: "Search Notes")
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Menu {
                        Picker("Sort", selection: $viewModel.sortOrder) {
                            ForEach(NotesViewModel.SortOrder.allCases, id: \.self) { order in
                                Text(order.rawValue).tag(order)
                            }
                        }
                        
                        Divider()
                        
                        if viewModel.selectedTag != nil {
                            Button("Clear Filter") {
                                viewModel.selectedTag = nil
                            }
                        }
                        
                        Menu("Filter by Tag") {
                            ForEach(viewModel.allTags, id: \.self) { tag in
                                Button {
                                    viewModel.selectedTag = tag
                                } label: {
                                    HStack {
                                        Text(tag)
                                        if viewModel.selectedTag == tag {
                                            Image(systemName: "checkmark")
                                        }
                                    }
                                }
                            }
                        }
                    } label: {
                        Image(systemName: "line.3.horizontal.decrease.circle")
                    }
                }
                
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showingAddNote = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddNote) {
                AddNoteView(viewModel: viewModel)
            }
        }
    }
}


// MARK: - Note Row View
/// A view that displays a single note in the list.
struct NoteRowView: View {
    /// The note to display.
    let note: Note
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(note.title)
                    .font(.headline)
                    .lineLimit(1)
                
                if note.isFavorite {
                    Image(systemName: "star.fill")
                        .foregroundStyle(.yellow)
                        .font(.caption)
                }
            }
            
            if !note.content.isEmpty {
                Text(note.content)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
            }
            
            HStack {
                Text(note.updatedAt, style: .relative)
                    .font(.caption2)
                    .foregroundStyle(.tertiary)
                
                if !note.tags.isEmpty {
                    Text(".")
                        .foregroundStyle(.tertiary)
                    
                    Text(note.tags.joined(separator: ", "))
                        .font(.caption2)
                        .foregroundStyle(.blue)
                }
            }
        }
        .padding(.vertical, 4)
    }
}


// MARK: - Note Detail View
/// A view that displays the details of a note and allows the user to edit it.
struct NoteDetailView: View {
    /// The note to display.
    @State var note: Note
    /// The view model that manages the state of the view.
    let viewModel: NotesViewModel
    /// The presentation mode of the view.
    @Environment (\.dismiss) var dismiss
    /// A boolean that indicates whether the view is in editing mode.
    @State private var isEditing = false
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Title
                if isEditing {
                    TextField("Title", text: $note.title)
                        .font(.title.bold())
                } else {
                    Text(note.title)
                        .font(.title.bold())
                }
                
                // Tags
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack {
                        ForEach(note.tags, id: \.self) { tag in
                            Text(tag)
                                .font(.caption)
                                .padding(.horizontal, 10)
                                .padding(.vertical, 5)
                                .background(Color.blue.opacity(0.1))
                                .foregroundStyle(.blue)
                                .cornerRadius(15)
                        }
                    }
                }
                
                // Content
                if isEditing {
                    TextEditor(text: $note.content)
                        .frame(minHeight: 200)
                } else {
                    Text(note.content.isEmpty ? "No Content" : note.content)
                        .foregroundStyle(note.content.isEmpty ? .secondary : .primary)
                }
                
                // Metadata
                VStack(alignment: .leading, spacing: 5) {
                    Text("Created: \(note.createdAt.formatted())")
                    Text("Updated: \(note.updatedAt.formatted())")
                }
                .font(.caption)
                .foregroundStyle(.secondary)
                
                Spacer()
            }
            .padding()
        }
        .navigationTitle(isEditing ? "Edit Note" : "")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button(isEditing ? "Done": "Edit") {
                    if isEditing {
                        viewModel.updateNote(note)
                    }
                    
                    isEditing.toggle()
                }
            }
            
            ToolbarItem(placement: .topBarTrailing) {
                Button {
                    viewModel.toggleFavorite(note)
                    note.isFavorite.toggle()
                } label: {
                    Image(systemName: note.isFavorite ? "star.fill" : "star")
                        .foregroundStyle(note.isFavorite ? .yellow : .gray)
                }
            }
        }
    }
}


// MARK: - Add Note View
/// A view that allows the user to add a new note.
struct AddNoteView: View {
    /// The view model that manages the state of the view.
    let viewModel: NotesViewModel
    /// The presentation mode of the view.
    @Environment(\.dismiss) var dismiss
    
    /// The title of the new note.
    @State private var title = ""
    /// The content of the new note.
    @State private var content = ""
    /// The text of the new tag.
    @State private var tagText = ""
    /// The tags of the new note.
    @State private var tags: [String] = []
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Title") {
                    TextField("Note Title", text: $title)
                }
                
                Section("Content") {
                    TextEditor(text: $content)
                        .frame(minHeight: 100)
                }
                
                Section("Tags") {
                    HStack {
                        TextField("Add Tag", text: $tagText)
                            .textInputAutocapitalization(.never)
                        
                        Button("Add") {
                            let trimmed = tagText.trimmingCharacters(in: .whitespaces)
                            if !trimmed.isEmpty && !tags.contains(trimmed) {
                                tags.append(trimmed)
                                tagText = ""
                            }
                        }
                        .disabled(tagText.isEmpty)
                    }
                    
                    if !tags.isEmpty {
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack {
                                ForEach(tags, id: \.self) { tag in
                                    HStack(spacing: 5) {
                                        Text(tag)
                                        Button {
                                            tags.removeAll {$0 == tag}
                                        } label: {
                                            Image(systemName: "xmark.circle.fill")
                                                .foregroundStyle(.gray)
                                        }
                                    }
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 5)
                                    .background(Color.blue.opacity(0.1))
                                    .cornerRadius(15)
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("New Note")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        viewModel.addNote(title: title, content: content, tags: tags)
                        dismiss()
                    }
                    .disabled(title.isEmpty)
                }
            }
        }
    }
}

//
//  15_Sheets_Alerts_Modals.swift
//  02-SwiftUI-Basics
//
//  Created by Aakash Madhavlal Gupta on 12/02/26.
//

import SwiftUI

/// A view that demonstrates how to present sheets, alerts, and other modal
/// views in SwiftUI.
///
/// This file provides a comprehensive overview of the various ways to present
/// modal content, including sheets, full-screen covers, alerts, confirmation
/// dialogs, and popovers.
///
/// ## Topics
///
/// ### Sheets
/// - ``SheetExample``
/// - ``SheetWithData``
/// - ``SheetDetentsExample``
///
/// ### Alerts
/// - ``AlertExamples``
/// - ``AlertWithData``
///
/// ### Confirmation Dialogs
/// - ``ConfirmationDialogExample``
///
/// ### Popovers
/// - ``PopoverExample``
///
struct _5_Sheets_Alerts_Modals: View {
    var body: some View {
        PopoverExample()
    }
}

#Preview {
    _5_Sheets_Alerts_Modals()
}


/// A view that demonstrates how to present a sheet and a full-screen cover.
///
/// A sheet is a modal view that is presented on top of the current view. A
/// full-screen cover is similar to a sheet, but it covers the entire screen.
struct SheetExample: View {
    /// A state variable that determines whether the sheet is shown.
    @State private var showSheet = false
    /// A state variable that determines whether the full-screen cover is shown.
    @State private var showFullScreen = false
    
    var body: some View {
        VStack(spacing: 20) {
            Button("Show Sheet") {
                showSheet = true
            }
            
            Button("Show Full Screen") {
                showFullScreen = true
            }
        }
        .sheet(isPresented: $showSheet) {
            SheetContent()
        }
        .fullScreenCover(isPresented: $showFullScreen) {
            FullScreenContent()
        }
    }
}


/// The content of the sheet.
struct SheetContent: View {
    /// The presentation mode of the sheet.
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationStack {
            VStack {
                Text("Sheet Content")
            }
            .navigationTitle("Sheet")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
}


/// The content of the full-screen cover.
struct FullScreenContent: View {
    /// The presentation mode of the full-screen cover.
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        VStack {
            Text("Full Screen Cover")
            Button("Dismiss") {
                dismiss()
            }
        }
    }
}


/// A view that demonstrates how to present a sheet with data.
///
/// You can use the `sheet(item:content:)` modifier to present a sheet with
/// data. The `item` parameter is a binding to an optional identifiable object.
/// When the object is not `nil`, the sheet is presented.
struct SheetWithData: View {
    /// The currently selected item.
    @State private var selectedItem: String?
    
    /// The items to display in the list.
    let items = ["Apple", "Banana", "Cherry"]
    
    var body: some View {
        List(items, id: \.self) { item in
            Button(item) {
                selectedItem = item
            }
        }
        .sheet(item: $selectedItem) { item in
//            // item is non-optional String here
            Text("Selected: \(item)")
        }
    }
}

/// An extension that makes `String` conform to `Identifiable`.
extension String: Identifiable {
    public var id: String { self }
}


/// A view that demonstrates how to use presentation detents to control the
/// size of a sheet.
///
/// You can use the `presentationDetents(_:)` modifier to specify a set of
/// heights at which a sheet can rest.
@available(iOS 16.0, *)
struct SheetDetentsExample: View {
    /// A state variable that determines whether the sheet is shown.
    @State private var showSheet = false
    
    var body: some View {
        Button("Show Sheet") {
            showSheet = true
        }.sheet(isPresented: $showSheet) {
            ScrollView {
                VStack(spacing: 20) {
                    ForEach(0..<30) { item in
                        Text("Item \(item)")
                    }
                }
                .padding()
            }
            .presentationDetents([.medium, .large, .fraction(0.25), .height(200)])
            .presentationDragIndicator(.visible)
            .presentationCornerRadius(25)
            .presentationBackground(.thinMaterial)
        }
    }
}



/// A view that demonstrates how to present alerts.
///
/// An alert is a modal view that displays a message to the user. You can use
/// alerts to confirm actions, display errors, or prompt the user for input.
struct AlertExamples: View {
    /// A state variable that determines whether the basic alert is shown.
    @State private var showAlert = false
    /// A state variable that determines whether the destructive alert is shown.
    @State private var showDestructiveAlert = false
    /// A state variable that determines whether the text field alert is shown.
    @State private var showTextFieldAlert = false
    /// The text entered in the text field alert.
    @State private var inputText = ""
    
    var body: some View {
        VStack(spacing: 20)  {
            // Basic alert
            Button("Show Basic Alert") {
                showAlert = true
            }
            .alert("Title", isPresented: $showAlert) {
                Button("OK") {}
            } message: {
                Text("This is the alert message.")
            }
            
            // // Alert with multiple buttons
            Button("Show Destructive Alert") {
                showDestructiveAlert = true
            }
            .alert("Delete Item?", isPresented: $showDestructiveAlert) {
                Button("Cancel", role: .cancel) { }
                Button("Delete", role: .destructive) {
                    deleteItem()
                }
            } message: {
                Text("This action cannot be undone.")
            }
            
            // Alert with text field
            Button("Show Text Field Alert") {
                showTextFieldAlert = true
            }
            .alert("Enter Name", isPresented: $showTextFieldAlert) {
                TextField("Name", text: $inputText)
                Button("Cancel", role: .cancel) {
                    inputText = ""
                }
                
                Button("Save") {
                    saveName(inputText)
                    inputText = ""
                }
            } message: {
                Text("Please enter your name.")
            }
        }
    }
    
    /// A placeholder for a function that deletes an item.
    func deleteItem() { }
    /// A placeholder for a function that saves a name.
    func saveName(_ name: String) { }
}


/// A view that demonstrates how to present an alert with data.
///
/// You can use the `alert(item:content:)` modifier to present an alert with
/// data. The `item` parameter is a binding to an optional identifiable object.
/// When the object is not `nil`, the alert is presented.
struct AlertWithData: View {
    /// The current error.
    @State private var error: AppError?
    
    var body: some View {
        Button("Trigger Failed") {
            error = AppError.networkFailed
        }
        .alert(item: $error) { error in
            Alert(
                title: Text("Error"),
                message: Text(error.message),
                dismissButton: .default(Text("OK"))
            )
        }
    }
}

/// A data structure that represents an app error.
struct AppError: Identifiable {
    let id = UUID()
    let message: String
    
    static let networkFailed = AppError(message: "Network request failed")
    static let invalidData = AppError(message: "Invalid data received")
}


/// A view that demonstrates how to present a confirmation dialog.
///
/// A confirmation dialog is a modal view that asks the user to confirm an
/// action.
struct ConfirmationDialogExample: View {
    /// A state variable that determines whether the confirmation dialog is shown.
    @State private var showDialog = false
    /// A state variable that determines whether the photo dialog is shown.
    @State private var showPhotoDialog = false
    
    var body: some View {
        VStack(spacing: 20) {
            Button("Show Confirmation") {
                showDialog = true
            }
            .confirmationDialog("Are you sure?", isPresented: $showDialog, titleVisibility: .visible) {
                Button("Confirm") { }
                Button("Cancel", role: .cancel) { }
            } message: {
                Text("This action is irreversible.")
            }
            
            Button("Choose Photo Source") {
                showPhotoDialog = true
            }
            .confirmationDialog("Select Photo", isPresented: $showPhotoDialog) {
                Button("Camera") {
                    // Open camera
                }
                Button("Photo Library") {
                    // Open photo library
                }
                Button("Cancel", role: .cancel) { }
            }
        }
    }
}


/// A view that demonstrates how to present a popover.
///
/// A popover is a modal view that is presented in a small window that is
/// attached to another view.
struct PopoverExample: View {
    /// A state variable that determines whether the popover is shown.
    @State private var showPopover = false
    
    var body: some View {
        Button("Show Popover") {
            showPopover = true
        }
        .popover(isPresented: $showPopover, arrowEdge: .bottom) {
            VStack {
                Text("Popover Content")
                    .font(.headline)
                
                Text("This is displayed in a popover")
                    .font(.caption)
                
                Button("Dismiss") {
                    showPopover = false
                }
            }
            .padding()
            .presentationCompactAdaptation(.popover)
        }
    }
}

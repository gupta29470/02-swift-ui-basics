//
//  07_Grid.swift
//  02-SwiftUI-Basics
//
//  Created by Aakash Madhavlal Gupta on 23/01/26.
//

import SwiftUI

/// A view that demonstrates the use of `Grid` for creating two-dimensional
/// layouts.
///
/// This file provides examples of how to use `Grid` and `GridRow` to create
/// flexible and adaptive grid-based layouts.
///
/// ## Topics
///
/// ### Grid
/// - ``GridExample``
/// - ``GridColumnSizes``
/// - ``FormGrid``
///
struct _7_Grid: View {
    var body: some View {
        FormGrid()
    }
}

#Preview {
    _7_Grid()
}

/// A view that demonstrates the basic usage of `Grid`.
///
/// A `Grid` is a view that arranges its children in a two-dimensional layout.
/// You can use `GridRow` to create rows in the grid, and you can control the
/// alignment and spacing of the cells.
struct GridExample: View {
    var body: some View {
        Grid(alignment: .leading, horizontalSpacing: 10, verticalSpacing: 10) {
            GridRow {
                Text("Row 1, Col 1")
                Text("Row 1, Col 2")
                Text("Row 1, Col 3")
            }
            GridRow {
                Text("Row 2, Col 1")
                Text("Row 2, Col 2")
                Text("Row 2, Col 3")
            }
            GridRow {
                Text("Row 3, Col 1")
                // Span multiple columns
                Text("Row 3, Col 2")
                    .gridCellColumns(2)
            }
        }
        .padding()
    }
}


/// A view that demonstrates how to create a grid with different column sizes.
///
/// You can use the `.frame` modifier to specify the size of the cells in a
/// grid. You can also use the `.gridCellUnsizedAxes` modifier to prevent a
/// view from being resized by the grid.
struct GridColumnSizes: View {
    var body: some View {
        Grid {
            GridRow {
                Text("Fixed")
                    .frame(width: 80)
                Text("Flexible")
                    .frame(maxWidth: .infinity)
                Text("Fixed")
                    .frame(width: 80)
            }
            
            Divider()
                .gridCellUnsizedAxes(.horizontal)
            
            GridRow {
                Text("A")
                Text("B")
                Text("C")
            }
        }
        .padding()
    }
}


/// A view that demonstrates how to use a grid for form-like layouts.
///
/// Grids are a great way to create form-like layouts, as they make it easy to
/// align the labels and text fields.
struct FormGrid: View {
    /// The user's email address.
    @State private var email = ""
    /// The user's name.
    @State private var name = ""
    
    var body: some View {
        Grid(alignment: .leading) {
            GridRow {
                Text("Name:")
                    .gridColumnAlignment(.trailing)
                TextField("Enter name", text: $name)
            }
            GridRow {
                Text("Email:")
                    .gridColumnAlignment(.trailing)
                TextField("Enter email", text: $email)
            }
        }
    }
}

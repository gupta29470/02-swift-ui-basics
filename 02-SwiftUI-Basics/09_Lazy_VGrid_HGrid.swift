//
//  09_Lazy_VGrid_HGrid.swift
//  02-SwiftUI-Basics
//
//  Created by Aakash Madhavlal Gupta on 23/01/26.
//

import SwiftUI

/// A view that demonstrates the use of `LazyVGrid` and `LazyHGrid` for
/// creating grid-based layouts with lazy loading.
///
/// This file provides examples of how to use these lazy grids to create
/// flexible and adaptive layouts that only render views when they are visible.
///
/// ## Topics
///
/// ### Lazy Grids
/// - ``LazyVGridExample``
/// - ``GridItemTypesExample``
/// - ``PinterestGrid``
/// - ``LazyHGridExample``
///
struct _9_Lazy_VGrid_HGrid: View {
    var body: some View {
        LazyHGridExample()
    }
}

#Preview {
    _9_Lazy_VGrid_HGrid()
}

/// A view that demonstrates the basic usage of `LazyVGrid`.
///
/// A `LazyVGrid` is a view that arranges its children in a grid, but only
/// creates the views when they are about to become visible. This makes it
/// much more performant than a regular `Grid` for large lists.
struct LazyVGridExample: View {
    /// The columns to display in the grid.
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible()),
    ]
    
    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 10) {
                ForEach(0..<100) { index in
                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color.blue)
                        .frame(height: 100)
                        .overlay(Text("\(index)").foregroundStyle(.white))
                }
            }
            .padding()
        }
    }
}


/// A view that demonstrates the different types of `GridItem`.
///
/// You can use `GridItem` to define the layout of the columns in a `LazyVGrid`
/// or the rows in a `LazyHGrid`.
///
/// ### GridItem Types
/// - `.fixed(_:)`: Creates a column with a fixed width.
/// - `.flexible(minimum:maximum:)`: Creates a column that can grow or shrink
///   to fill the available space.
/// - `.adaptive(minimum:maximum:)`: Creates as many columns as can fit in the
///   available space, with each column having a minimum and maximum width.
struct GridItemTypesExample: View {
    /// A set of fixed-width columns.
    let fixedColumns = [
        GridItem(.fixed(100)),
        GridItem(.fixed(100)),
        GridItem(.fixed(100)),
    ]
    
    /// A set of flexible-width columns.
    let flexibleColumns = [
        GridItem(.flexible(minimum: 50, maximum: 200)),
        GridItem(.flexible()),
        GridItem(.flexible()),
    ]
    
    /// A set of adaptive columns.
    let adaptiveColumns = [
        GridItem(.adaptive(minimum: 80, maximum: 120))
    ]
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 30) {
                Text("Fixed Columns").font(.headline)
                LazyVGrid(columns: fixedColumns) {
                    ForEach(0..<4) { index in
                        Color.red.frame(height: 50).overlay(Text("\(index)"))
                    }
                }
                
                Text("Flexible Columns").font(.headline)
                LazyVGrid(columns: flexibleColumns) {
                    ForEach(0..<6) { index in
                        Color.green.frame(height: 50).overlay(Text("\(index)"))
                    }
                }
                
                Text("Adaptive Columns").font(.headline)
                LazyVGrid(columns: adaptiveColumns) {
                    ForEach(0..<9) { index in
                        Color.blue.frame(height: 50).overlay(Text("\(index)"))
                    }
                }
            }
            .padding()
        }
    }
}


/// A view that demonstrates how to create a Pinterest-style layout with
/// varying item heights.
///
/// You can create a Pinterest-style layout by using a `LazyVGrid` with
/// flexible columns and giving each item a random height.
struct PinterestGrid: View {
    /// The columns to display in the grid.
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
    ]
    
    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 10) {
                ForEach(0..<20) { index in
                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color(hue: Double(index) / 50, saturation: 0.7, brightness: 0.9))
                        .frame(height: CGFloat.random(in: 100...250))
                        .overlay(Text("\(index)"))
                }
            }
            .padding()
        }
    }
}

/// A view that demonstrates the use of `LazyHGrid`.
///
/// A `LazyHGrid` is a view that arranges its children in a grid that grows
/// horizontally, but only creates the views when they are about to become
/// visible.
struct LazyHGridExample: View {
    /// The rows to display in the grid.
    let rows = [
        GridItem(.fixed(100)),
        GridItem(.fixed(100)),
    ]
    
    var body: some View {
        ScrollView(.horizontal,) {
            LazyHGrid(rows: rows, spacing: 10) {
                ForEach(0..<50) { index in
                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color.purple)
                        .frame(width: 100)
                        .overlay(Text("\(index)").foregroundStyle(.white))
                }
            }
        }
    }
}

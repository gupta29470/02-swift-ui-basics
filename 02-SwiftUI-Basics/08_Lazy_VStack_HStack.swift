//
//  08_Lazy_VStack_HStack.swift
//  02-SwiftUI-Basics
//
//  Created by Aakash Madhavlal Gupta on 23/01/26.
//

import SwiftUI

/// A view that demonstrates the use of `LazyVStack` and `LazyHStack` for
/// creating performant scrolling layouts.
///
/// This file provides examples of how to use these lazy stacks to create
/// layouts that only render views when they are visible, which is essential
/// for performance with large lists.
///
/// ## Topics
///
/// ### Lazy Stacks
/// - ``LazyStackExample``
/// - ``PinnedHeadersExample``
/// - ``LazyHStackExample``
///
struct _8_Lazy_VStack_HStack: View {
    var body: some View {
        LazyHStackExample()
    }
}

#Preview {
    _8_Lazy_VStack_HStack()
}

/// A view that demonstrates the basic usage of `LazyVStack`.
///
/// A `LazyVStack` is a view that arranges its children in a vertical line, but
/// only creates the views when they are about to become visible. This makes it
/// much more performant than a regular `VStack` for large lists.
struct LazyStackExample: View {
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 10) {
                ForEach(0..<1000) { index in
                    // Only visible rows are created
                    Text("Row \(index)")
                        .onAppear {
                            print("Row \(index) appeared")
                        }
                }
            }
        }
    }
}

/// A view that demonstrates the use of pinned headers and footers in a
/// `LazyVStack`.
///
/// You can use the `pinnedViews` parameter of a `LazyVStack` to make section
/// headers and footers stick to the top or bottom of the screen as you scroll.
struct PinnedHeadersExample: View {
    /// The sections to display in the list.
    let sections = ["A", "B", "C", "D", "E"]
    
    var body: some View {
        ScrollView {
            LazyVStack(pinnedViews: [.sectionHeaders, .sectionFooters]) {
                ForEach(sections, id: \.self) { section in
                    Section {
                        ForEach(0..<20) { index in
                            Text("\(section) - Item \(index)")
                                .frame(maxWidth: .infinity)
                                .padding()
                        }
                    } header: {
                        Text("Section \(section)")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .foregroundStyle(.white)
                    } footer: {
                        Text("End of \(section)")
                            .font(.caption)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 5)
                            .background(Color.gray.opacity(0.3))
                    }
                }
            }
        }
    }
}


/// A view that demonstrates the use of `LazyHStack`.
///
/// A `LazyHStack` is a view that arranges its children in a horizontal line,
/// but only creates the views when they are about to become visible. This makes
/// it much more performant than a regular `HStack` for large lists.
struct LazyHStackExample: View {
    var body: some View {
        ScrollView(.horizontal) {
            LazyHStack(spacing: 15) {
                ForEach(0..<100) { index in
                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color.blue)
                        .frame(width: 100, height: 150)
                        .overlay(Text("\(index)").foregroundStyle(.white))
                }
            }
            .padding()
        }
    }
}

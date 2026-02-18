//
//  06_Geometry.swift
//  02-SwiftUI-Basics
//
//  Created by Aakash Madhavlal Gupta on 21/01/26.
//

import SwiftUI

/// A view that demonstrates the use of `GeometryReader` for adaptive layouts.
///
/// This file provides examples of how to use `GeometryReader` to get the size
/// and position of a view, which can then be used to create layouts that adapt
/// to the available space.
///
/// ## Topics
///
/// ### Geometry
/// - ``GeometryReaderExample``
/// - ``CoordinateSpaceExample``
/// - ``NamedCoordinateSpace``
/// - ``GeometryReaderCaveat``
///
struct _6_Geometry: View {
    var body: some View {
        GeometryReaderCaveat()
    }
}

#Preview {
    _6_Geometry()
}

/// A view that demonstrates the basic usage of `GeometryReader`.
///
/// `GeometryReader` is a view that provides access to the size and coordinate
/// space of its parent. You can use this information to create layouts that
/// adapt to the available space.
struct GeometryReaderExample: View {
    var body: some View {
        GeometryReader { geometry in
            VStack {
                Text("Width: \(Int(geometry.size.width))")
                Text("Height: \(Int(geometry.size.height))")
                
                // Use geometry for calculations
                HStack(spacing: 0) {
                    Color.red
                        .frame(width: geometry.size.width * 0.3)
                    
                    Color.blue
                        .frame(width: geometry.size.width * 0.7)
                }
            }
        }
    }
}


/// A view that demonstrates the use of coordinate spaces.
///
/// SwiftUI uses a system of coordinate spaces to determine the position of
/// views on the screen. You can use the `.frame(in:)` modifier to get the
/// frame of a view in a specific coordinate space.
///
/// ### Coordinate Spaces
/// - `.global`: The coordinate space of the entire screen.
/// - `.local`: The coordinate space of the view itself.
/// - `.named(_:)`: A custom coordinate space that you can define.
struct CoordinateSpaceExample: View {
    var body: some View {
        VStack {
            GeometryReader { outer in
                VStack {
                    Text("Outer: \(Int(outer.frame(in: .global).minY))")
                    
                    GeometryReader { inner in
                        VStack {
                            Text("Inner global Y: \(Int(inner.frame(in: .global).minY))")
                            Text("Inner local Y: \(Int(inner.frame(in: .local).minY))")
                        }
                    }
                    .frame(height: 100)
                    .background(Color.blue.opacity(0.3))
                }
            }
        }
    }
}


/// A view that demonstrates the use of a named coordinate space.
///
/// You can use the `.coordinateSpace(name:)` modifier to create a custom
/// coordinate space. This can be useful for tracking the position of views
/// within a scroll view or other complex layout.
struct NamedCoordinateSpace: View {
    var body: some View {
        ScrollView {
            VStack {
                ForEach(0..<20) { index in
                    GeometryReader { geo in
                        Text("Item \(index)")
                            .frame(maxWidth: .infinity)
                            .background(
                                // Color based on position in scroll view
                                Color.blue.opacity(
                                    Double(geo.frame(in: .named("scroll")).minY) / 500
                                )
                            )
                    }
                    .frame(height: 50)
                }
            }
        }
        .coordinateSpace(name: "scroll")
    }
}


/// A view that demonstrates a common caveat of `GeometryReader`.
///
/// `GeometryReader` is a "greedy" view, which means it will expand to fill all
/// the available space in its parent. This can sometimes lead to unexpected
/// layout behavior. To avoid this, you can give the `GeometryReader` an
/// explicit frame.
struct GeometryReaderCaveat: View {
    var body: some View {
        VStack {
            Text("Above")
            
            // GeometryReader expands to fill
            GeometryReader { geo in
                Text("Size: \(Int(geo.size.width))x\(Int(geo.size.height))")
            }
            .background(Color.yellow)
            // Give it explicit height to prevent taking all space
            .frame(height: 50)
            
            Text("Below")
        }
    }
}

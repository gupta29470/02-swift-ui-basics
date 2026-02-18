//
//  04_Layout_System.swift
//  02-SwiftUI-Basics
//
//  Created by Aakash Madhavlal Gupta on 21/01/26.
//

import SwiftUI

/// A view that demonstrates the basic layout containers in SwiftUI.
///
/// This file provides examples of `VStack`, `HStack`, and `ZStack`, which are
/// the fundamental building blocks for layout in SwiftUI.
///
/// ## Topics
///
/// ### Layout Containers
/// - ``VStackExample``
/// - ``HStackExample``
/// - ``ZStackExample``
///
struct _4_Layout_System: View {
    var body: some View {
        ZStackExample()
    }
}

#Preview {
    _4_Layout_System()
}

// VStack, HStack, ZStack

/// A view that demonstrates the use of `VStack` for vertical layouts.
///
/// A `VStack` arranges its children in a vertical line. You can control the
/// alignment and spacing of the children.
///
/// ### Alignment Options
/// - `.leading`: Aligns the children to the leading edge.
/// - `.center`: Aligns the children to the center.
/// - `.trailing`: Aligns the children to the trailing edge.
///
/// You can also use `listRowSeparatorLeading` and `listRowSeparatorTrailing`
/// for more control over the alignment of separators in a list.
struct VStackExample: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("First")
            Text("Second")
            Text("Third")
        }
    }
}


/// A view that demonstrates the use of `HStack` for horizontal layouts.
///
/// An `HStack` arranges its children in a horizontal line. You can control the
/// alignment and spacing of the children.
///
/// ### Alignment Options
/// - `.top`: Aligns the children to the top edge.
/// - `.center`: Aligns the children to the center.
/// - `.bottom`: Aligns the children to the bottom edge.
/// - `.firstTextBaseline`: Aligns the children based on the baseline of the
///   first line of text.
/// - `.lastTextBaseline`: Aligns the children based on the baseline of the
///   last line of text.
struct HStackExample: View {
    var body: some View {
        HStack(alignment: .top, spacing: 20) {
            Text("Left")
            Text("Center\nTall")
            Text("Right")
        }
    }
}



/// A view that demonstrates the use of `ZStack` for overlaying views.
///
/// A `ZStack` overlays its children on top of each other, from back to front.
/// You can control the alignment of the children within the stack.
///
/// ### Alignment Options
/// - `.topLeading`: Aligns the children to the top-leading corner.
/// - `.top`: Aligns the children to the top edge.
/// - `.topTrailing`: Aligns the children to the top-trailing corner.
/// - `.leading`: Aligns the children to the leading edge.
/// - `.center`: Aligns the children to the center.
/// - `.trailing`: Aligns the children to the trailing edge.
/// - `.bottomLeading`: Aligns the children to the bottom-leading corner.
/// - `.bottom`: Aligns the children to the bottom edge.
/// - `.bottomTrailing`: Aligns the children to the bottom-trailing corner.
struct ZStackExample: View {
    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            // Bottom layer
            Color.blue
                .frame(width: 200, height: 200)
            
            // Middle layer
            Color.green
                .frame(width: 150, height: 150)
            
            // Top layer
            Text("Top")
                .padding()
                .background(Color.white)
        }
    }
}

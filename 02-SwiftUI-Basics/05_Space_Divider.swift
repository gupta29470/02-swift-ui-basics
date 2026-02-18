//
//  05_Space_Divider.swift
//  02-SwiftUI-Basics
//
//  Created by Aakash Madhavlal Gupta on 21/01/26.
//

import SwiftUI

/// A view that demonstrates the use of `Spacer`, `Divider`, and the `.frame`
/// modifier for controlling layout.
///
/// This file provides examples of how to use these tools to create flexible
/// and adaptive layouts in SwiftUI.
///
/// ## Topics
///
/// ### Layout Tools
/// - ``SpacerExample``
/// - ``HStackSpacerExample``
/// - ``DividerExample``
/// - ``MinSpacerExample``
/// - ``FrameExmaples``
/// - ``SizingBehaviour``
///
struct _5_Space_Divider: View {
    var body: some View {
        SizingBehaviour()
    }
}

#Preview {
    _5_Space_Divider()
}

/// A view that demonstrates the use of `Spacer` in a `VStack`.
///
/// A `Spacer` is a flexible view that expands to fill the available space in a
/// stack. You can use it to push content apart and create flexible layouts.
struct SpacerExample: View {
    var body: some View {
        VStack {
            // Spacer pushes content apart
            Text("Top")
            
            Spacer() // Flexible space
            
            Text("Middle")
            
            Spacer()
            
            Spacer() // Two spacers = this gets 2x space
            
            Text("Bottom")
        }
    }
}


/// A view that demonstrates the use of `Spacer` in an `HStack`.
///
/// In an `HStack`, a `Spacer` pushes views to the leading and trailing edges.
struct HStackSpacerExample: View {
    var body: some View {
        HStack {
            Text("Left")
            Spacer()  // Pushes items to edges
            Text("Right")
        }
    }
}


/// A view that demonstrates the use of `Divider`.
///
/// A `Divider` is a view that creates a horizontal or vertical line to
/// separate content.
struct DividerExample: View {
    var body: some View {
        VStack {
            Text("Section 1")
            Divider()  // Horizontal line
            Text("Section 2")
            Divider()
                .background(Color.red)
                .frame(height: 2)
            Text("Section 3")
        }
        
        HStack {
            Text("Left")
            Divider() // Vertical in HStack
                .frame(height: 50)
            Text("Right")
        }
    }
}

/// A view that demonstrates the use of `Spacer` with a minimum length.
///
/// You can specify a minimum length for a `Spacer` to ensure that it always
/// occupies at least a certain amount of space.
struct MinSpacerExample: View {
    var body: some View {
        HStack {
            Text("Item")
            Spacer(minLength: 50)  // At least 50 points
            Text("Item")
        }
    }
}


/// A view that demonstrates the use of the `.frame` modifier.
///
/// The `.frame` modifier allows you to specify the size and alignment of a
/// view. You can use it to create fixed-size views, flexible views with
/// constraints, and views that fill the available space.
struct FrameExmaples: View {
    var body: some View {
        VStack(spacing: 20) {
            // Fixed size
            Text("Fixed")
                .frame(width: 100, height: 100)
                .background(Color.blue)
            
            // Flexible size with constraints
            Text("Flexible")
                .frame(
                    minWidth: 50,
                    maxWidth: 200,
                    minHeight: 30,
                    maxHeight: 100
                )
                .background(Color.green)
            
            // Infinite max = fill available space
            Text("Fill Width")
                .frame(maxWidth: .infinity)
                .background(Color.orange)
            
            // Fill both dimensions
            Text("Fill both")
                .frame(
                    maxWidth: .infinity,
                    maxHeight: .infinity
                )
            
            // Alignment within frame
            Text("Aligned")
                .frame(
                    width: 200,
                    height: 100,
                    alignment: .topLeading
                )
                .background(Color.pink)
        }
    }
}

/// A view that demonstrates the difference between fixed and flexible sizing.
///
/// Views with a fixed size will always occupy the specified amount of space.
/// Views with a flexible size will expand to fill the available space.
struct SizingBehaviour: View {
    var body: some View {
        HStack {
            // Fixed width
            Text("Fixed")
                .frame(width: 200)
                .background(Color.red)
            
            // Fills remaining space
            Text("Flexible")
                .frame(maxWidth: .infinity)
                .background(Color.blue)
            
            // Fixed width
            Text("Fixed width")
                .frame(width: 100)
                .background(Color.green)
        }
    }
}

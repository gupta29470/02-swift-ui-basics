//
//  02_View_Protocol_Body.swift
//  02-SwiftUI-Basics
//
//  Created by Aakash Madhavlal Gupta on 18/01/26.
//

import SwiftUI

/// A view that explores the `View` protocol, the `body` property, and related concepts.
///
/// This file provides a detailed explanation of the core building block of
/// SwiftUI: the `View` protocol. It covers the following topics:
///
/// - The structure of the `View` protocol and its `body` property.
/// - The concept of opaque return types (`some View`).
/// - How and when the `body` property is computed.
/// - The importance of keeping the `body` a pure function.
/// - View identity and its impact on state preservation.
/// - The role of `@ViewBuilder` in composing views.
///
/// By understanding these concepts, you can write more efficient and predictable
/// SwiftUI code.
///
/// ## Topics
///
/// ### View Protocol
/// - ``MyView``
/// - ``ComputedBodyView``
/// - ``BadView``
/// - ``GoodView``
///
/// ### View Identity
/// - ``IdentityExample``
/// - ``PreservedIdentityView``
/// - ``ExplicitIdentityView``
///
/// ### ViewBuilder
/// - ``ViewBuilderExample``
/// - ``CustomContainer``
/// - ``ConditionalViewBuilder``
/// - ``makeContent(for:)``
///
struct _2_View_Protocol_Body: View {
    var body: some View {
        ExplicitIdentityView()
    }
}

#Preview {
    _2_View_Protocol_Body()
}


/*
 // Every SwiftUI view conforms to View protocol
 public protocol View {
     associatedtype Body: View
     
     @ViewBuilder
     var body: Self.Body { get }
 }

 // 'some View' is an opaque return type
 // Compiler knows exact type, but we don't need to specify it
 struct MyView: View {
     var body: some View {
         Text("Hello")  // Actual type is Text, hidden behind 'some View'
     }
 }

 // Why 'some View'?
 // Complex views have complex types:
 // ModifiedContent<ModifiedContent<Text, _PaddingLayout>, _BackgroundStyleModifier<Color>>
 // 'some View' hides this complexity
 */


// Body Computation
// body is the computed property - called when SwiftUI needs to render

/// A view that demonstrates when the `body` property is computed.
///
/// The `body` property of a view is a computed property, which means it's
/// re-evaluated whenever SwiftUI needs to render the view. This typically
/// happens when the view's state changes.
///
/// In this example, a `print` statement is included in the `body` to show that
/// it's re-computed every time the `count` state variable changes.
struct ComputedBodyView: View {
    /// A state variable that triggers re-computation of the `body`.
    @State private var count = 0
    
    var body: some View {
        // This runs every time 'count' changes
        let _ = print("Body computed, count = \(count)")
        
        VStack {
            Text("\(count)")
            Button("Increment") {
                count += 1
            }
        }
    }
}

// IMPORTANT: body should be PURE
// - No side effects
// - Same state = same output
// - Don't modify state in body
// ❌ BAD - modifying state in body

/// A view that demonstrates an incorrect way to modify state.
///
/// The `body` property should be a pure function of the view's state. This
/// means that for the same state, it should always return the same view. You
/// should never modify state within the `body` property, as this can lead to
/// unpredictable behavior and infinite loops.
///
/// In this example, uncommenting the `count += 1` line would cause an
/// infinite loop, as modifying the state would trigger a re-computation of the
/// `body`, which would in turn modify the state again.
struct BadView: View {
    /// A state variable that should not be modified in the `body`.
    @State private var count = 0
    
    var body: some View {
        // count += 1  // ❌ Causes infinite loop!
        Text("Count: \(count)")
    }
}


// ✅ GOOD - state modification in actions

/// A view that demonstrates the correct way to modify state.
///
/// State should be modified in response to events, such as user actions or
/// lifecycle events. In this example, the `count` state variable is modified
/// in the `onAppear` and `onTapGesture` event handlers, which is the correct
/// way to manage state in SwiftUI.
struct GoodView: View {
    /// A state variable that is modified in event handlers.
    @State private var count = 0
    var body: some View {
        Text("Count \(count)")
            .onAppear {
                count = 10
            }
            .onTapGesture {
                count += 1
            }
    }
}



// View Identity and Lifetime
// SwiftUI tracks views by:
// 1. Structural identity (position in view hierarchy)
// 2. Explicit identity (id modifier or Identifiable

/// A view that demonstrates structural identity.
///
/// SwiftUI uses the structure of your view hierarchy to identify views. If a
/// view is in the same position in the hierarchy, SwiftUI considers it to be
/// the same view.
///
/// In this example, the `if` and `else` branches create two different `Text`
/// views. When the `useRed` state variable changes, SwiftUI destroys the old
/// `Text` view and creates a new one. This means that any state associated
/// with the `Text` view is not preserved.
struct IdentityExample: View {
    /// A state variable that controls which view is shown.
    @State private var useRed: Bool = true
    
    var body: some View {
        VStack {
            // Structural identity - same position = same view
            if useRed {
                Text("Red")
                    .foregroundStyle(.red)
            } else {
                Text("Blue")
                    .foregroundStyle(.blue)
            }
            
            // SwiftUI sees these as DIFFERENT views (if/else branches)
            // State is NOT preserved when switching
            
            Button("Toogle") {
                useRed.toggle()
            }
        }
    }
}


/// A view that demonstrates how to preserve view identity.
///
/// To preserve the identity of a view, you should use the same view type and
/// apply modifiers to change its appearance.
///
/// In this example, a single `Text` view is used, and its text and foreground
/// color are changed based on the `useRed` state variable. Because the same
/// `Text` view is used, its identity is preserved, and any state associated
...
HIDDEN: content may be truncated. To show the full content, re-run the command with the --dangerously-show-full-output flag.
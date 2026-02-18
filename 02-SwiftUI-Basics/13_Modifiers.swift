//
//  13_Modifiers.swift
//  02-SwiftUI-Basics
//
//  Created by Aakash Madhavlal Gupta on 02/02/26.
//

import SwiftUI

/// A view that demonstrates the use of modifiers in SwiftUI.
///
/// This file provides a comprehensive overview of how to use modifiers to
/// customize the appearance and behavior of your views. It covers the
/// following topics:
///
/// - The importance of modifier order.
/// - Common modifiers for text, layout, and effects.
/// - How to create custom modifiers.
/// - How to apply modifiers conditionally.
/// - The difference between environment and regular modifiers.
///
/// ## Topics
///
/// ### Modifier Order
/// - ``ModifierOrderExample``
/// - ``FrameOrderExample``
///
/// ### Common Modifiers
/// - ``CommonModifier``
/// - ``ImageModifiers``
///
/// ### Custom Modifiers
/// - ``CardModifierExample``
/// - ``BorderedStyle``
/// - ``ConditionalModifierExample``
///
/// ### Environment Modifiers
/// - ``EnvironmentModifierExample``
/// - ``OverrideEnvironmentModifier``
/// - ``ModifierTypes``
///
struct _3_Modifiers: View {
    var body: some View {
        ConditionalModifierExample()
    }
}

#Preview {
    _3_Modifiers()
}


/// A view that demonstrates the importance of modifier order.
///
/// Modifiers are applied in the order they are written. Each modifier wraps
/// the previous view in a new view, so the order in which you apply them can
/// have a significant impact on the final result.
struct ModifierOrderExample: View {
    var body: some View {
        VStack(spacing: 20) {
            // Padding then background
            Text("Padding → Background")
                .padding()
                .background(Color.yellow)
            
            // Background then padding (different result!)
            Text("Padding → Background")
                .background(Color.yellow)
                .padding()
            
            // Each modifier wraps the previous result
            Text("Multiple")
                .padding()
                .background(Color.red)
                .padding()
                .background(Color.blue)
        }
    }
}


/// A view that demonstrates the effect of modifier order with the `.frame`
/// modifier.
struct FrameOrderExample: View {
    var body: some View {
        VStack(spacing: 30) {
            // Background fills frame
            Text("Frame → Background")
                .frame(width: 200, height: 100)
                .background(Color.green)
            
            // Background only behind text
            Text("Background → Frame")
                .background(Color.green)
                .frame(width: 200, height: 100)
        }
    }
}


/// A view that demonstrates some of the most common modifiers in SwiftUI.
struct CommonModifier: View {
    var body: some View {
        VStack(spacing: 20) {
            // Text modifiers
            Text("Styled Text")
                .font(.title)
                .fontWeight(.bold)
                .foregroundStyle(.blue)
                .italic()
                .underline()
                .strikethrough(true, color: .red)
            
            // Layout modifiers
            Text("Layout")
                .frame(width: 200, height: 50)
                .padding()
                .background(Color.yellow)
                .cornerRadius(10)
            
            // Border and shadow
            Text("Bordered")
                .padding()
                .border(Color.black, width: 2)
                .shadow(color: .gray, radius: 5, x: 2, y: 2)
            
            // Clip shape
            Text("Clipped")
                .padding()
                .background(Color.purple)
                .clipShape(Capsule())
            
            // Opacity
            Text("Semi-transparent")
                .padding()
                .background(Color.orange)
                .opacity(0.5)
        }
    }
}


/// A view that demonstrates some of the common modifiers for images.
struct ImageModifiers: View {
    var body: some View {
        VStack {
            Image(systemName: "star.fill")
                .font(.system(size: 50))
                .foregroundStyle(.yellow)
            
            Image(systemName: "person.circle")
                .resizable()
                .scaledToFit()
                .frame(width: 100, height: 100)
                .clipShape(Circle())
                .overlay(
                    Circle().stroke(Color.blue, lineWidth: 3)
                )
            
            // SF Symbol with multiple colors
            Image(systemName: "cloud.sun.fill")
                .symbolRenderingMode(.multicolor)
                .font(.system(size: 50))
        }
    }
}



/// A custom modifier that applies a card-like style to a view.
///
/// You can create custom modifiers by creating a struct that conforms to the
/// `ViewModifier` protocol.
struct CardModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding()
            .background(Color.white)
            .cornerRadius(15)
            .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 2)
    }
}

/// An extension that adds a `cardStyle()` method to `View`.
///
/// You can create an extension to `View` to make it easier to apply your
/// custom modifiers.
extension View {
    func cardStyle() -> some View {
        modifier(CardModifier())
    }
}

/// A view that demonstrates how to use a custom modifier.
struct CardModifierExample: View {
    var body: some View {
        VStack {
            Text("Card Content")
                .cardStyle()
            
            // Or with modifier directly
            Text("Another Card")
                .modifier(CardModifier())
        }
        .padding()
        .background(Color.gray.opacity(0.2))
    }
}


/// A configurable custom modifier that applies a border to a view.
struct BorderedStyle: ViewModifier {
    let color: Color
    let width: CGFloat
    let cornerRadius: CGFloat
    
    func body(content: Content) -> some View {
        content
            .padding()
            .overlay(
                RoundedRectangle(
                    cornerRadius: cornerRadius
                )
                .stroke(color, lineWidth: width)
            )
    }
}


/// An extension that adds a `borderStyle()` method to `View`.
extension View {
    func borderStyle(
        color: Color = .blue,
        width: CGFloat = 2,
        cornerRadius: CGFloat = 10
    ) -> some View {
        modifier(BorderedStyle(color: color, width: width, cornerRadius: cornerRadius))
    }
}


/// An extension that adds a conditional `if()` method to `View`.
///
/// This extension allows you to apply a modifier conditionally.
extension View {
    @ViewBuilder
    func `if`<Transform: View>(_ condition: Bool, transform: (Self) -> Transform) -> some View {
        if condition {
            transform(self)
        } else {
            self
        }
    }
}

/// A view that demonstrates how to apply a modifier conditionally.
struct ConditionalModifierExample: View {
    /// A state variable that determines whether the view is highlighted.
    @State private var isHighlighted = false
    
    var body: some View {
        Text("Conditional")
            .if(isHighlighted) { view in
                view
                    .foregroundStyle(.white)
                    .background(Color.blue)
            }
            .onTapGesture {
                isHighlighted.toggle()
            }
    }
}


/// A custom modifier that applies different content based on a condition.
struct ConditionalWrapper<TrueContent: View, FalseContent: View>: ViewModifier {
    let condition: Bool
    @ViewBuilder let trueContent: (Content) -> TrueContent
    @ViewBuilder let falseContent: (Content) -> FalseContent
    
    func body(content: Content) -> some View {
        if condition {
            trueContent(content)
        } else {
            falseContent(content)
        }
    }
}


/// A view that demonstrates the use of environment modifiers.
///
/// Environment modifiers are modifiers that apply to a view and all of its
/// children.
struct EnvironmentModifierExample: View {
    var body: some View {
        VStack {
            Text("Line 1")
            Text("Line 2")
            Text("Line 3")
        }
        .font(.title)  // Applies to all Text views
        .foregroundStyle(.blue)
    }
}

/// A view that demonstrates how to override an environment modifier.
///
/// You can override an environment modifier by applying a new modifier to a
/// child view.
struct OverrideEnvironmentModifier: View {
    var body: some View {
        VStack {
            Text("Blue (inherited)")
            Text("Red (overridden)")
                .foregroundStyle(.red)
            Text("Blue (inherited)")
        }
        .foregroundStyle(.blue)
    }
}


/// A view that demonstrates the difference between environment and regular
/// modifiers.
///
/// Environment modifiers, like `.font`, are passed down to child views.
/// Regular modifiers, like `.frame`, are not.
struct ModifierTypes: View {
    var body: some View {
        VStack {
            // font is environment - applies to children
            VStack {
                Text("Large")
                Text("Also Large")
            }
            .font(.largeTitle)
            
            // frame is NOT environment - only applies to VStack
            VStack {
                Text("Not 300 wide")
                Text("Container is 300 wide")
            }
            .frame(width: 300)
            .background(Color.yellow)
        }
    }
}

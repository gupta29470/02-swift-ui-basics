//
//  CustomViewsAndViewBuilder.swift
//  02-SwiftUI-Basics
//
//  Created by Aakash Madhavlal Gupta on 14/02/26.
//

import SwiftUI

/// A view that demonstrates how to create custom views and use advanced
/// composition techniques in SwiftUI.
///
/// This file provides a comprehensive overview of how to create reusable
/// components, generic container views, and use result builders and preference
/// keys to create complex and flexible layouts.
///
/// ## Topics
///
/// ### Reusable Components
/// - ``PrimaryButton``
/// - ``StyledButton``
///
/// ### Generic Container Views
/// - ``Card``
/// - ``ConditionalStack``
/// - ``LoadingView``
///
/// ### Advanced Techniques
/// - ``ArrayBuilder``
/// - ``SizePreferenceKey``
/// - ``BoundsPreferenceKey``
/// - ``TabBarWithIndicator``
///
struct CustomViewsAndViewBuilder: View {
    var body: some View {
        TabBarWithIndicator()
    }
}

#Preview {
    CustomViewsAndViewBuilder()
}


/// A simple, reusable primary button component.
///
/// This view demonstrates how to create a simple, reusable component that can
/// be used throughout your app.
struct PrimaryButton: View {
    /// The title of the button.
    let title: String
    /// The action to perform when the button is tapped.
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .fontWeight(.bold)
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.blue)
                .cornerRadius(10)
        }
    }
}


/// A button component with multiple styles.
///
/// This view demonstrates how to create a more complex component with
/// multiple styles that can be configured when the view is created.
struct StyledButton: View {
    /// The style of the button.
    enum Style {
        case primary, secondary, destructive
        
        /// The background color for the style.
        var backgroundColor: Color {
            switch self {
            case .primary: return .blue
            case .secondary: return .gray
            case .destructive: return .red
            }
        }
        
        /// The foreground color for the style.
        var foregroundColor: Color {
            switch self {
            case .primary, .destructive: return .white
            case .secondary: return .primary
            }
        }
    }
    
    /// The title of the button.
    let title: String
    /// The style of the button.
    let style: Style
    /// The action to perform when the button is tapped.
    let action: () -> Void
    
    /// Creates a new styled button.
    ///
    /// - Parameters:
    ///   - title: The title of the button.
    ///   - style: The style of the button.
    ///   - action: The action to perform when the button is tapped.
    init(_ title: String, style: Style = .primary, action: @escaping () -> Void) {
        self.title = title
        self.style = style
        self.action = action
    }
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .fontWeight(.semibold)
                .foregroundStyle(style.foregroundColor)
                .padding()
                .frame(maxWidth: .infinity)
                .background(style.backgroundColor)
                .cornerRadius(10)
        }
    }
}


/// A view that demonstrates how to use the `StyledButton` component.
struct ButtonDemo: View {
    var body: some View {
        VStack(spacing: 16) {
            StyledButton("Primary") {}
            StyledButton("Secondary", style: .secondary) {}
            StyledButton("Delete", style: .destructive) {}
        }
        .padding()
    }
}


/// A generic container view that applies a card-like style to its content.
///
/// This view demonstrates how to create a generic container view that can
/// wrap any content.
struct Card<Content: View>: View {
    /// The content of the card.
    @ViewBuilder let content: Content
    
    var body: some View {
        content
            .padding()
            .background(Color.white)
            .cornerRadius(15)
            .shadow(color: .black.opacity(0.1), radius: 5, y: 2)
    }
}

/// A container view that arranges its content in a horizontal or vertical
/// stack based on a condition.
struct ConditionalStack<Content: View>: View {
    /// A boolean that determines whether the stack is horizontal.
    let isHorizontal: Bool
    /// The content of the stack.
    @ViewBuilder let content: Content
    
    var body: some View {
        if isHorizontal {
            HStack {
                content
            }
        } else {
            VStack { content }
        }
    }
}


/// A container view that displays a loading indicator over its content when
/// it is in a loading state.
struct LoadingView<Content: View>: View {
    /// A boolean that determines whether the view is in a loading state.
    let isLoading: Bool
    /// The content of the view.
    @ViewBuilder let content: Content
    
    var body: some View {
        ZStack {
            content
                .disabled(isLoading)
                .blur(radius: isLoading ? 3 : 0)
            
            if isLoading {
                ProgressView()
                    .scaleEffect(1.5)
            }
        }
    }
}

/// A view that demonstrates how to use the generic container views.
struct ContainerDemo: View {
    /// A boolean that determines whether the view is in a loading state.
    @State private var isLoading = false
    
    var body: some View {
        LoadingView(isLoading: isLoading) {
            VStack {
                Card {
                    Text("Card Content")
                    Text("More Content")
                }
                
                Button("Toggle Loading") {
                    isLoading.toggle()
                }
            }
        }
    }
}


/// A custom result builder that builds an array of elements.
///
/// Result builders are a powerful feature of Swift that allow you to create
/// domain-specific languages for building complex objects.
@resultBuilder
struct ArrayBuilder<Element> {
    static func buildBlock(_ components: Element...) -> [Element] {
        components
    }
    
    static func buildOptional(_ component: [Element]?) -> [Element] {
        component ?? []
    }
    
    static func buildEither(first component: [Element]) -> [Element] {
        component
    }
    
    static func buildEither(second component: [Element]) -> [Element] {
        component
    }
    
    static func buildArray(_ components: [[Element]]) -> [Element] {
        components.flatMap { $0 }
    }
}


/// A function that uses the `ArrayBuilder` to build an array of strings.
///
/// - Parameter items: A closure that returns an array of strings.
/// - Returns: An array of strings.
func buildMenu(@ArrayBuilder<String> items: () -> [String]) -> [String] {
    items()
}

/// A menu that is built using the `buildMenu` function.
let menu = buildMenu {
    "Home"
    "Profile"
    "Settings"
}


/// A custom view modifier that applies a set of modifiers conditionally.
struct ConditionalModifiers: ViewModifier {
    /// The condition to evaluate.
    let condition: Bool
    
    func body(content: Content) -> some View {
        if condition {
            content
                .foregroundStyle(.red)
                .fontWeight(.bold)
        } else {
            content
        }
    }
}


/// A preference key that is used to pass a `CGSize` value up the view
/// hierarchy.
///
/// Preference keys are a mechanism for passing data from a child view to a
/// parent view.
struct SizePreferenceKey: PreferenceKey {
    static var defaultValue: CGSize = .zero
    
    static func reduce(value: inout CGSize, nextValue: () -> CGSize) {
        value = nextValue()
    }
}

/// A view that reports its size to its parent view using the
/// `SizePreferenceKey`.
struct SizeReportingView: View {
    var body: some View {
        Text("Hello, World!")
            .background(
                GeometryReader { geometry in
                    Color.clear
                        .preference(key: SizePreferenceKey.self, value: geometry.size)
                }
            )
    }
}


/// A view that reads the size of its child view using the `SizePreferenceKey`.
struct ParentView_2: View {
    /// The size of the child view.
    @State private var childSize: CGSize = .zero
    
    var body: some View {
        VStack {
            SizeReportingView()
                .onPreferenceChange(SizePreferenceKey.self) { size in
                    childSize = size
                }
            
            Text("Child size: \(Int(childSize.width)) x \(Int(childSize.height))")
        }
    }
}


/// A preference key that is used to pass a dictionary of `CGRect` values up
/// the view hierarchy.
struct BoundsPreferenceKey: PreferenceKey {
    static var defaultValue: [String: CGRect] = [:]
    
    static func reduce(value: inout [String: CGRect], nextValue: () -> [String: CGRect]) {
        value.merge(nextValue()) {$1}
    }
}


/// A view that demonstrates how to use preference keys to create a tab bar
/// with an indicator that animates to the selected tab.
struct TabBarWithIndicator: View {
    /// The currently selected tab.
    @State private var selectedTab = "Home"
    /// The frames of the tabs.
    @State private var tabRects: [String: CGRect] = [:]
    
    /// The tabs to display.
    let tabs = ["Home", "Search", "Profile"]
    
    var body: some View {
        VStack {
            HStack {
                ForEach(tabs, id: \.self) { tab in
                    Text(tab)
                        .padding()
                        .background(
                            GeometryReader { geo in
                                Color.clear
                                    .preference(
                                        key: BoundsPreferenceKey.self,
                                        value: [tab: geo.frame(in: .named("tabs"))]
                                    )
                            }
                        )
                        .onTapGesture {
                            withAnimation {
                                selectedTab = tab
                            }
                        }
                }
            }
            .coordinateSpace(name: "tabs")
            .onPreferenceChange(BoundsPreferenceKey.self) { rects in
                tabRects = rects
            }
            .background(alignment: .bottomLeading) {
                if let rect = tabRects[selectedTab] {
                    Rectangle()
                        .fill(Color.blue)
                        .frame(width: rect.width, height: 3)
                        .offset(x: rect.minX)
                }
            }
            
            Spacer()
        }
    }
}

//
//  10_ScrollView.swift
//  02-SwiftUI-Basics
//
//  Created by Aakash Madhavlal Gupta on 23/01/26.
//

import SwiftUI

/// A view that demonstrates the use of `ScrollView` for creating scrollable
/// content.
///
/// This file provides examples of how to create vertical, horizontal, and
/// bidirectional scroll views. It also covers pull-to-refresh and how to
/// control the scroll position.
///
/// ## Topics
///
/// ### ScrollView
/// - ``ScrollViewExample``
/// - ``HorizontalScrollView``
/// - ``BidirectionalScroll``
/// - ``PullToRefresh``
/// - ``ScollPositionExample``
/// - ``LegacyScrollPosition``
///
struct _0_ScrollView: View {
    var body: some View {
        LegacyScrollPosition()
    }
}

#Preview {
    _0_ScrollView()
}

/// A view that demonstrates the basic usage of `ScrollView`.
///
/// A `ScrollView` is a view that allows its content to be scrolled. You can
/// create a vertical scroll view by placing your content inside a `ScrollView`.
struct ScrollViewExample: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                ForEach(0..<20) { index in
                    Text("Item \(index)")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue.opacity(0.1))
                }
            }
        }
    }
}

/// A view that demonstrates how to create a horizontal `ScrollView`.
///
/// You can create a horizontal scroll view by passing `.horizontal` as the
/// first parameter to the `ScrollView` initializer. You can also hide the
/// scroll indicators by setting `showsIndicators` to `false`.
struct HorizontalScrollView: View {
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 15) {
                ForEach(0..<20) { index in
                    RoundedRectangle(cornerRadius: 15)
                        .fill(Color.green)
                        .frame(width: 120, height: 180)
                        .overlay(Text("Card \(index)").foregroundStyle(.white))
                }
            }
            .padding()
        }
    }
}


/// A view that demonstrates how to create a bidirectional `ScrollView`.
///
/// You can create a scroll view that scrolls in both directions by passing an
/// array containing `.horizontal` and `.vertical` to the `ScrollView`
/// initializer.
struct BidirectionalScroll: View {
    var body: some View {
        ScrollView([.horizontal, .vertical]) {
            VStack(spacing: 10) {
                ForEach(0..<30) { row in
                    HStack(spacing: 10) {
                        ForEach(0..<30) { col in
                            Text("\(row),\(col)")
                                .frame(width: 60, height: 60)
                                .background(Color.orange)
                        }
                    }
                }
            }
        }
    }
}

/// A view that demonstrates how to add pull-to-refresh to a `ScrollView`.
///
/// You can use the `.refreshable` modifier to add pull-to-refresh to a
/// `ScrollView`. The action you provide will be executed when the user pulls
/// down to refresh the content.
struct PullToRefresh: View {
    /// The items to display in the scroll view.
    @State private var items = Array(0..<20)
    
    var body: some View {
        ScrollView {
            LazyVStack {
                ForEach(items, id: \.self) { item in
                    Text("Item \(item)")
                        .padding()
                }
            }
        }
        .refreshable {
            // Async refresh action
            try? await Task.sleep(nanoseconds: 1_000_000_000)
            items.shuffle()
        }
    }
}


/// A view that demonstrates how to control the scroll position in iOS 17 and
/// later.
///
/// You can use the `.scrollPosition(id:)` modifier to bind the scroll
/// position to a state variable. You can then change the value of the state
/// variable to programmatically scroll to a specific view.
@available(iOS 17.0, *)
struct ScollPositionExample: View {
    /// The current scroll position.
    @State private var scrollPosition: Int?
    
    var body: some View {
        VStack {
            ScrollView {
                LazyVStack {
                    ForEach(0..<100) { index in
                        Text("Item \(index)")
                            .id(index)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(scrollPosition == index ? Color.yellow : Color.clear)
                    }
                }
            }
            .scrollPosition(id: $scrollPosition)
            
            HStack {
                Button("Go to 0") { scrollPosition = 0 }
                Button("Go to 50") { scrollPosition = 50 }
                Button("Go to 99") { scrollPosition = 99 }
            }
        }
    }
}


/// A view that demonstrates how to control the scroll position in iOS 14 and
/// later.
///
/// You can use `ScrollViewReader` to programmatically scroll to a specific
/// view. You can use the `scrollTo(_:anchor:)` method of the
/// `ScrollViewProxy` to scroll to a view with a specific ID.
struct LegacyScrollPosition: View {
    var body: some View {
        ScrollViewReader { proxy in
            VStack {
                ScrollView {
                    LazyVStack {
                        ForEach(0..<100) { index in
                            Text("Item \(index)")
                                .id(index)
                                .padding()
                        }
                    }
                }
                
                HStack {
                    Button("Top") {
                        withAnimation {
                            proxy.scrollTo(0, anchor: .top)
                        }
                    }
                    
                    Button("Middle") {
                        withAnimation {
                            proxy.scrollTo(50, anchor: .center)
                        }
                    }
                    
                    Button("Bottom") {
                        withAnimation {
                            proxy.scrollTo(99, anchor: .center)
                        }
                    }
                }
            }
        }
    }
}

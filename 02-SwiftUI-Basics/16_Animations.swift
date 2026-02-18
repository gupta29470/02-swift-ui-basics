//
//  16_Animations.swift
//  02-SwiftUI-Basics
//
//  Created by Aakash Madhavlal Gupta on 12/02/26.
//

import SwiftUI

/// A view that demonstrates the various animation techniques in SwiftUI.
///
/// This file provides a comprehensive overview of how to create animations in
/// SwiftUI, from simple implicit animations to complex keyframe and hero
/// animations.
///
/// ## Topics
///
/// ### Implicit Animations
/// - ``WithAnimationExample``
/// - ``AnimationModifierExample``
///
/// ### Animation Types
/// - ``AnimationTypesExample``
///
/// ### Transitions
/// - ``TransitionExample``
///
/// ### Advanced Animations
/// - ``PhaseAnimationExample``
/// - ``MultiPhaseAnimation``
/// - ``KeyframeAnimationExample``
/// - ``MatchedGeometryExample``
/// - ``HeroAnimationExample``
///
struct _6_Animations: View {
    var body: some View {
        HeroAnimationExample()
    }
}

#Preview {
    _6_Animations()
}


/// A view that demonstrates how to use `withAnimation` to create implicit
/// animations.
///
/// The `withAnimation` block tells SwiftUI to animate any changes to the
/// view's state that occur within the block.
struct WithAnimationExample: View {
    /// The current scale of the star.
    @State private var scale = 1.0
    /// The current rotation of the star.
    @State private var rotation = 0.0
    /// The current opacity of the star.
    @State private var opacity = 1.0
    
    var body: some View {
        VStack(spacing: 30) {
            Image(systemName: "star.fill")
                .font(.system(size: 50))
                .foregroundStyle(.yellow)
                .scaleEffect(scale)
                .rotationEffect(.degrees(rotation))
                .opacity(opacity)
            
            Button("Animate") {
                withAnimation(.easeInOut(duration: 0.5)) {
                    scale = scale == 1.0 ? 1.5 : 1.0
                    rotation += 180
                    opacity = opacity == 1.0 ? 0.5 : 1.0
                }
            }
        }
    }
}


/// A view that demonstrates how to use the `.animation` modifier to create
/// implicit animations.
///
/// The `.animation` modifier tells SwiftUI to animate any changes to the
/// view's state that affect the modified view.
struct AnimationModifierExample: View {
    /// A boolean that determines whether the rectangle is expanded.
    @State private var isExpanded: Bool = false
    
    var body: some View {
        VStack {
            RoundedRectangle(cornerRadius: 20)
                .fill(isExpanded ? Color.blue: Color.red)
                .frame(width: isExpanded ? 300 : 100, height: isExpanded ? 300 : 100)
                .animation(.spring(response: 0.5, dampingFraction: 0.6), value: isExpanded)
            
            Button("Toggle") {
                isExpanded.toggle()
            }
        }
    }
}


/// A view that demonstrates the different types of animations available in
/// SwiftUI.
struct AnimationTypesExample: View {
    /// A boolean that triggers the animations.
    @State private var animate = false
    
    var body: some View {
        VStack(spacing: 15) {
            // Linear
            AnimatedCircle(animate: animate, color: .red, label: "Linear")
                .animation(.linear(duration: 1), value: animate)
            
            // Ease In
            AnimatedCircle(animate: animate, color: .orange, label: "Ease In")
                .animation(.easeIn(duration: 1), value: animate)
            
            // Ease Out
            AnimatedCircle(animate: animate, color: .yellow, label: "Ease Out")
                .animation(.easeOut(duration: 1), value: animate)
            
            // Ease In Out
            AnimatedCircle(animate: animate, color: .green, label: "Ease In Out")
                .animation(.easeInOut(duration: 1), value: animate)
            
            // Spring
            AnimatedCircle(animate: animate, color: .blue, label: "Spring")
                .animation(.spring(response: 0.5, dampingFraction: 0.5, blendDuration: 0.5), value: animate)
            
            // Bouncy
            AnimatedCircle(animate: animate, color: .purple, label: "Bouncy")
                .animation(.bouncy, value: animate)
            
            // Snappy
            AnimatedCircle(animate: animate, color: .pink, label: "Snappy")
                .animation(.snappy, value: animate)
            
            Button("Animate all") {
                animate.toggle()
            }
        }
    }
}

/// A helper view that displays an animated circle.
struct AnimatedCircle: View {
    /// A boolean that determines whether the circle is animated.
    let animate: Bool
    /// The color of the circle.
    let color: Color
    /// The label for the circle.
    let label: String
    
    var body: some View {
        HStack {
            Text(label)
                .frame(width: 80)
            
            Circle()
                .fill(color)
                .frame(width: 30, height: 30)
                .offset(x: animate ? 150 : 0)
            
            Spacer()
        }
        .padding(.horizontal)
    }
}


/// A view that demonstrates the different types of transitions available in
/// SwiftUI.
///
/// A transition is an animation that is applied when a view is inserted or
/// removed from the view hierarchy.
struct TransitionExample: View {
    /// A boolean that determines whether the views are shown.
    @State private var showView = false
    
    var body: some View {
        VStack {
            Button("Toggle") {
                withAnimation {
                    showView.toggle()
                }
            }
            
            if showView {
                // Default transition (opacity)
                Text("Opacity(Default)")
                    .padding()
                    .background(Color.blue)
                    .transition(.opacity)
            }
            
            if showView {
                // Slide transition
                Text("Slide")
                    .padding()
                    .background(Color.red)
                    .transition(.slide)
            }
            
            if showView {
                // Scale transition
                Text("Scale")
                    .padding()
                    .background(Color.green)
                    .transition(.scale)
            }
            
            if showView {
                // Move transition
                Text("Move")
                    .padding()
                    .background(Color.yellow)
                    .transition(.move(edge: .bottom))
            }
            
            if showView {
                // Combined transition
                Text("Scale + Opacity")
                    .padding()
                    .background(Color.orange)
                    .transition(.scale.combined(with: .opacity))
            }
            
            if showView {
                // Asymmetric transition
                Text("Asymmetric")
                    .padding()
                    .background(Color.purple)
                    .transition(
                        .asymmetric(
                            insertion: .scale.combined(with: .opacity),
                            removal: .slide
                        )
                    )
            }
        }
    }
}


/// An extension that adds a custom slide transition.
extension AnyTransition {
    static var customSlide: AnyTransition {
        .modifier(
            active: CustomSlideModifier(offset: 200, opacity: 0),
            identity: CustomSlideModifier(offset: 0, opacity: 1)
        )
    }
}


/// A custom view modifier that creates a slide effect.
struct CustomSlideModifier: ViewModifier {
    /// The horizontal offset of the view.
    let offset: CGFloat
    /// The opacity of the view.
    let opacity: Double
    
    func body(content: Content) -> some View {
        content
            .offset(x: offset)
            .opacity(opacity)
    }
}


/// A view that demonstrates how to use phase animations in iOS 17 and later.
///
/// Phase animations allow you to create complex animations by defining a
/// sequence of phases.
@available(iOS 17.0, *)
struct PhaseAnimationExample: View {
    /// A boolean that triggers the animation.
    @State private var isAnimating = false
    
    var body: some View {
        VStack {
            Image(systemName: "star.fill")
                .font(.system(size: 50))
                .foregroundStyle(.red)
                .phaseAnimator([false, true], trigger: isAnimating) { content, phase in
                    content
                        .scaleEffect(phase ? 1.2: 1.0)
                        .opacity(phase ? 1.0: 0.7)
                } animation: { phase in
                    phase ? .easeOut(duration: 0.2) : .easeOut(duration: 0.2)
                }
            
            Button("Animate") {
                isAnimating.toggle()
            }
        }
    }
}

/// An enumeration that defines the phases of a multi-phase animation.
@available(iOS 17.0, *)
enum AnimationPhase: CaseIterable {
    case initial, scale, rotate, finish
    
    /// The scale for each phase.
    var scale: Double {
        switch self {
        case .initial: return 1.0
        case .scale: return 1.5
        case .rotate: return 1.5
        case .finish: return 1.0
        }
    }
    
    /// The rotation for each phase.
    var rotate: Double {
        switch self {
        case .initial, .scale: return 0
        case .rotate, .finish: return 360
        }
    }
}


/// A view that demonstrates how to create a multi-phase animation.
@available(iOS 17.0, *)
struct MultiPhaseAnimation: View {
    /// A boolean that triggers the animation.
    @State private var trigger = false
    
    var body: some View {
        VStack {
            Image(systemName: "star.fill")
                .font(.system(size: 50))
                .foregroundStyle(.yellow)
                .phaseAnimator(AnimationPhase.allCases, trigger: trigger) { content, phase in
                    content
                        .scaleEffect(phase.scale)
                        .rotationEffect(.degrees(phase.rotate))
                } animation: { _ in
                        .spring(duration: 0.5)
                }
            
            Button("Animate") {
                trigger.toggle()
            }
        }
    }
}


/// A view that demonstrates how to use keyframe animations in iOS 17 and
/// later.
///
/// Keyframe animations allow you to create complex animations by defining a
/// sequence of keyframes.
@available(iOS 17.0, *)
struct KeyframeAnimationExample: View {
    /// A boolean that triggers the animation.
    @State private var trigger = false
    
    var body: some View {
        VStack {
            Image(systemName: "star.fill")
                .font(.system(size: 50))
                .foregroundStyle(.red)
                .keyframeAnimator(initialValue: AnimationValues(), trigger: trigger) { content, value in
                    content
                        .rotationEffect(value.rotation)
                        .scaleEffect(value.scale)
                        .offset(y: value.yOffset)
                } keyframes: { _ in
                    KeyframeTrack(\.rotation) {
                        CubicKeyframe(.degrees(0), duration: 0.1)
                        CubicKeyframe(.degrees(-20), duration: 0.1)
                        CubicKeyframe(.degrees(20), duration: 0.1)
                        CubicKeyframe(.degrees(-20), duration: 0.1)
                        CubicKeyframe(.degrees(20), duration: 0.1)
                        CubicKeyframe(.degrees(0), duration: 0.1)
                    }
                    
                    KeyframeTrack(\.scale) {
                        LinearKeyframe(1.0, duration: 0.3)
                        SpringKeyframe(1.2, duration: 0.2)
                        SpringKeyframe(1.0, duration: 0.2)
                    }
                    
                    KeyframeTrack(\.yOffset) {
                        LinearKeyframe(0, duration: 0.2)
                        SpringKeyframe(-20, duration: 0.2)
                        SpringKeyframe(0, duration: 0.2)
                    }
                }
            
            Button("Ring") {
                trigger.toggle()
            }
        }
    }
}

/// A data structure that defines the values to be animated in a keyframe
/// animation.
struct AnimationValues {
    var rotation = Angle.zero
    var scale = 1.0
    var yOffset = 0.0
}


/// A view that demonstrates how to use the `.matchedGeometryEffect` modifier to
/// create a hero animation.
///
/// The `.matchedGeometryEffect` modifier allows you to animate the transition
/// of a view from one state to another.
struct MatchedGeometryExample: View {
    /// A boolean that determines whether the view is expanded.
    @State private var isExpanded = false
    /// A namespace for the matched geometry effect.
    @Namespace private var animation
    
    var body: some View {
        VStack {
            if isExpanded {
                // Expanded view
                VStack {
                    RoundedRectangle(cornerRadius: 20)
                        .fill(Color.blue)
                        .matchedGeometryEffect(id: "Shape", in: animation)
                        .frame(width: 50, height: 50)
                    
                    Text("Expanded Content")
                        .padding()
                }
                .padding()
                .onTapGesture {
                    withAnimation(.spring) {
                        isExpanded = false
                    }
                }
            } else {
                // Collapsed view
                HStack {
                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color.blue)
                        .matchedGeometryEffect(id: "shape", in: animation)
                        .frame(width: 50, height: 50)
                    
                    Text("Tap to expand")
                    
                    Spacer()
                }
                .padding()
                .onTapGesture {
                    withAnimation(.spring) {
                        isExpanded = true
                    }
                }
            }
        }
    }
}


/// A view that demonstrates how to create a hero animation between two views.
struct HeroAnimationExample: View {
    /// The currently selected item.
    @State private var selectedItem: String?
    /// A namespace for the matched geometry effect.
    @Namespace private var namespace
    
    /// The items to display in the grid.
    let items = ["A", "B", "C", "D"]
    
    var body: some View {
        ZStack {
            // Grid of items
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 100))]) {
                ForEach(items, id: \.self) { item in
                    if selectedItem != item {
                        RoundedRectangle(cornerRadius: 15)
                            .fill(Color.blue)
                            .matchedGeometryEffect(id: item, in: namespace)
                            .frame(height: 100)
                            .overlay(Text(item).foregroundStyle(.white))
                            .onTapGesture {
                                withAnimation(.spring) {
                                    selectedItem = item
                                }
                            }
                    } else {
                        Color.clear
                            .frame(height: 100)
                    }
                }
            }
            .padding()
            
            // Expanded item
            if let item = selectedItem {
                RoundedRectangle(cornerRadius: 25)
                    .fill(Color.blue)
                    .matchedGeometryEffect(id: item, in: namespace)
                    .frame(height: 400)
                    .overlay(
                        VStack {
                            Text(item)
                                .font(.largeTitle)
                                .foregroundStyle(.white)
                            
                            Button("Close") {
                                withAnimation(.spring) {
                                    selectedItem = nil
                                }
                            }
                            .foregroundStyle(.white)
                        }
                    )
                    .padding()
            }
        }
    }
}

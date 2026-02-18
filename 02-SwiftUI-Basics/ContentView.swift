//
//  ContentView.swift
//  02-SwiftUI-Basics
//
//  Created by Aakash Madhavlal Gupta on 18/01/26.
//

import SwiftUI

/// The main view of the `02-SwiftUI-Basics` app.
///
/// This is the root view of the application. It is the first view that is
/// displayed when the app is launched.
struct ContentView: View {
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
        }
        .padding()
    }
}

#Preview {
    ContentView()
}

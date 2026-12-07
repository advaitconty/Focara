//
//  ContentView.swift
//  Focara
//
//  Created by Advait Contractor on 4/12/26.
//

import SwiftUI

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

#Preview(traits: .noTitleBar) {
    ContentView()
}

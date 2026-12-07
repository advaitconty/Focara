//
//  FocaraApp.swift
//  Focara
//
//  Created by Advait Contractor on 4/12/26.
//

import SwiftUI
import SwiftData

@main
struct FocaraApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .font(.app(.body))
        }
        .modelContainer(for: UserData.self)
        .windowStyle(.hiddenTitleBar)
        .defaultSize(width: 1080, height: 720)
    }
}

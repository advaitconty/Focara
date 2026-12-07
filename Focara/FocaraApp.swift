//
//  FocaraApp.swift
//  Focara
//
//  Created by Advait Contractor on 4/12/26.
//

import SwiftUI

// Bundled fonts (Focara/Fonts) load via ATSApplicationFontsPath in Info.plist
@main
struct FocaraApp: App {
    var body: some Scene {
        WindowGroup {
            WelcomeView()
                .font(.app(.body))   // default font for all text; see Font+App.swift
        }
        .windowStyle(.hiddenTitleBar)
        .defaultSize(width: 1080, height: 720)
    }
}

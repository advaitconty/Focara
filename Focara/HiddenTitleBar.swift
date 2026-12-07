//
//  HiddenTitleBar.swift
//  Focara
//
//  Hides the window title bar for the window hosting a view.
//  The app gets this from .windowStyle(.hiddenTitleBar); previews need it
//  applied to their window directly: #Preview(traits: .noTitleBar) { ... }
//

import SwiftUI
import AppKit

private struct HiddenTitleBarAccessor: NSViewRepresentable {
    func makeNSView(context: Context) -> NSView {
        let view = NSView()
        DispatchQueue.main.async { configure(view.window) }
        return view
    }

    func updateNSView(_ nsView: NSView, context: Context) {
        DispatchQueue.main.async { configure(nsView.window) }
    }

    private func configure(_ window: NSWindow?) {
        guard let window else { return }
        window.titleVisibility = .hidden
        window.titlebarAppearsTransparent = true
        window.styleMask.insert(.fullSizeContentView)
    }
}

extension View {
    /// Hides the title bar of the window this view is in, with content extending to the top edge.
    func hiddenTitleBarWindow() -> some View {
        background(HiddenTitleBarAccessor())
    }
}

struct NoTitleBarPreview: PreviewModifier {
    func body(content: Content, context: Void) -> some View {
        content.hiddenTitleBarWindow()
    }
}

extension PreviewTrait where T == Preview.ViewTraits {
    /// Preview with the window title bar hidden, matching the app's .hiddenTitleBar windows.
    static var noTitleBar: PreviewTrait<T> { .modifier(NoTitleBarPreview()) }
}

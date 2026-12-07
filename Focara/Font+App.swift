//
//  Font+App.swift
//  Focara
//

import SwiftUI

extension Font {
    /// App-wide font family. Change here to restyle the whole app.
    static let appFontName = "Fraunces"

    /// Custom-font equivalent of a system text style, at the system's size for that style.
    /// Use `.font(.app(.headline))` instead of `.font(.headline)`.
    static func app(_ style: Font.TextStyle) -> Font {
        let nsStyle: NSFont.TextStyle = switch style {
        case .largeTitle:  .largeTitle
        case .title:       .title1
        case .title2:      .title2
        case .title3:      .title3
        case .headline:    .headline
        case .subheadline: .subheadline
        case .callout:     .callout
        case .footnote:    .footnote
        case .caption:     .caption1
        case .caption2:    .caption2
        default:           .body
        }
        let size = NSFont.preferredFont(forTextStyle: nsStyle).pointSize
        return .custom(appFontName, size: size, relativeTo: style)
    }
}

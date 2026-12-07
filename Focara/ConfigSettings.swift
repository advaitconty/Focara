//
//  ConfigSettings.swift
//  Focara
//
//  Created by Advait Contractor on 4/12/26.
//

import Foundation

// Configuration Structs
struct BackgroundOption: Codable, Identifiable {
    var id: UUID = UUID()
    var backgroundName: String
    var description: String
}

struct FontOption: Codable, Identifiable {
    var id: UUID = UUID()
    var fontName: String
    var description: String
}

/// Settings
/// Modify only when update to fonts and backgrounds
/// are done

let backgrounds: [BackgroundOption] = [
    BackgroundOption(backgroundName: "Obsidian", description: "Rippled black sand under a faint glimmer"),
    BackgroundOption(backgroundName: "Switchback", description: "Light trails winding through a snowy mountain pass"),
    BackgroundOption(backgroundName: "Blood Moon", description: "A crimson moon hanging in a quiet night sky"),
    BackgroundOption(backgroundName: "Riviera Dusk", description: "A cliffside village glowing as the sun sets"),
    BackgroundOption(backgroundName: "Last Light", description: "A lakeside pier beneath a blazing sunset"),
    BackgroundOption(backgroundName: "First Light", description: "A thin band of dawn on a dark horizon"),
    BackgroundOption(backgroundName: "Highland Express", description: "A steam train crossing a green viaduct"),
    BackgroundOption(backgroundName: "Aurora Canyon", description: "Northern lights over an icy canyon"),
    BackgroundOption(backgroundName: "Stargazer", description: "The Milky Way over a lone explorer"),
    BackgroundOption(backgroundName: "Northern Wilds", description: "Snowcapped peaks above endless pines"),
    BackgroundOption(backgroundName: "Mirror Peak", description: "A jagged mountain mirrored on a twilight shore"),
    BackgroundOption(backgroundName: "Morning Haze", description: "Layered ridges fading into soft light"),
    BackgroundOption(backgroundName: "Lantern Lake", description: "A lakeside village lit up at nightfall"),
    BackgroundOption(backgroundName: "Cloud Nine", description: "Above a rolling sea of clouds"),
    BackgroundOption(backgroundName: "Roselight", description: "Mountain silhouettes against a rose-pink sky"),
    BackgroundOption(backgroundName: "Serene Ascent", description: "A snowy summit beneath golden clouds"),
    BackgroundOption(backgroundName: "Silent Pines", description: "Mist drifting through a deep green forest"),
]

/// Clock faces. Fonts live in Focara/Fonts and are registered in FocaraApp.init
let clockFonts: [FontOption] = [
    FontOption(fontName: "DSEG7 Classic", description: "Seven-segment LCD"),
    FontOption(fontName: "Bebas Neue", description: "Tall, condensed poster digits"),
    FontOption(fontName: "Orbitron", description: "Wide and futuristic"),
    FontOption(fontName: "Space Mono", description: "Retro monospaced"),
    FontOption(fontName: "Outfit", description: "Clean geometric sans"),
    FontOption(fontName: "Fraunces", description: "Soft, warm serif"),
    FontOption(fontName: "Major Mono Display", description: "Quirky monospaced display"),
    FontOption(fontName: "Big Shoulders Display", description: "Industrial condensed"),
    FontOption(fontName: "Chakra Petch", description: "Angular and technical"),
    FontOption(fontName: "Playfair Display", description: "Elegant high-contrast serif"),
]

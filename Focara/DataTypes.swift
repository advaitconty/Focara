//
//  DataTypes.swift
//  Focara
//
//  Created by Advait Contractor on 7/12/26.
//

import Foundation
import SwiftData

// Get preferred pomodoro timer style
enum PomodoroStyle: Codable, Hashable {
    case animedoro, pomodoro, countdown, fiftytwo17, ultradian, flowtime, microsprint
    
    var description: String {
        switch self {
        case .animedoro:
            return "Work with intention for 40 mins, then sink into an episode for 20 mins."
        case .pomodoro:
            return "The timeless classic. 25 mins of deep focus, 5 mins of rest, and a longer break every round."
        case .countdown:
            return "One uninterrupted period of time, for what matters."
        case .fiftytwo17:
            return "A rhythm drawn from studies of the most productive people. 52 mins of quiet focus, and 17 mins of real rest."
        case .ultradian:
            return "90 mins of deep work in step with your body's natural tides, then 10 mins to come back to the surface."
        case .flowtime:
            return "No clock to answer to. Work until the current slows, then rest in proportion to the time you gave."
        case .microsprint:
            return "10 strong mins with a 2 min pause. A gentle way in on the heavy days."
        }
    }
    
    var icon: String {
        switch self {
        case .animedoro:
            return "play.tv"
        case .pomodoro:
            return "timer"
        case .countdown:
            return "hourglass"
        case .fiftytwo17:
            return "chart.bar"
        case .ultradian:
            return "waveform.path.ecg"
        case .flowtime:
            return "water.waves"
        case .microsprint:
            return "bolt"
        }
    }
}

// User preferences
@Model
class UserData {
    var username: String
    var backgroundName: String = "Lantern Lake"
    var fontName: String = "Fraunces"
    var onboarded: Bool = false
    var pomodoroStyle: PomodoroStyle = PomodoroStyle.pomodoro
    
    // Pomodoro timer specific preferences
    // Animedoro
    var animedoroWorkLength: Int = 40
    var animedoroWatchLength: Int = 20
    
    // Pomodoro
    var pomodoroWorkLength: Int = 25
    var pomodoroShortBreakLength: Int = 5
    var pomodoroLongBreakLength: Int = 30
    
    // 52/17
    var fiftytwoSeventeenWorkLength: Int = 52
    var fiftytwoSeventeenBreakLength: Int = 17
    
    // Countdown
    var countdownLength: Int = 30
    
    // Ultradian
    var ultradianWorkLength: Int = 90
    var ultradianBreakLength: Int = 10
    
    // Micro-sprint
    var microsprintWorkLength: Int = 10
    var microsprintBreakLength: Int = 2
    
    // Flowtime
    // No Settings required for flow time
    
    init(username: String = "",
         backgroundName: String = "Lantern Lake",
         fontName: String = "Fraunces",
         onboarded: Bool = false,
         pomodoroStyle: PomodoroStyle = .pomodoro,
         animedoroWorkLength: Int = 40,
         animedoroWatchLength: Int = 20,
         pomodoroWorkLength: Int = 25,
         pomodoroShortBreakLength: Int = 5,
         pomodoroLongBreakLength: Int = 30,
         fiftytwoSeventeenWorkLength: Int = 52,
         fiftytwoSeventeenBreakLength: Int = 17,
         countdownLength: Int = 30,
         ultradianWorkLength: Int = 90,
         ultradianBreakLength: Int = 10,
         microsprintWorkLength: Int = 10,
         microsprintBreakLength: Int = 2) {
        self.username = username
        self.backgroundName = backgroundName
        self.fontName = fontName
        self.onboarded = onboarded
        self.pomodoroStyle = pomodoroStyle
        self.animedoroWorkLength = animedoroWorkLength
        self.animedoroWatchLength = animedoroWatchLength
        self.pomodoroWorkLength = pomodoroWorkLength
        self.pomodoroShortBreakLength = pomodoroShortBreakLength
        self.pomodoroLongBreakLength = pomodoroLongBreakLength
        self.fiftytwoSeventeenWorkLength = fiftytwoSeventeenWorkLength
        self.fiftytwoSeventeenBreakLength = fiftytwoSeventeenBreakLength
        self.countdownLength = countdownLength
        self.ultradianWorkLength = ultradianWorkLength
        self.ultradianBreakLength = ultradianBreakLength
        self.microsprintWorkLength = microsprintWorkLength
        self.microsprintBreakLength = microsprintBreakLength
    }

    /// Copies every field from another UserData. Used to load the stored record into
    /// the in-memory copy and to save the in-memory copy back. Add new fields here too.
    func copyValues(from other: UserData) {
        username = other.username
        backgroundName = other.backgroundName
        fontName = other.fontName
        onboarded = other.onboarded
        pomodoroStyle = other.pomodoroStyle
        animedoroWorkLength = other.animedoroWorkLength
        animedoroWatchLength = other.animedoroWatchLength
        pomodoroWorkLength = other.pomodoroWorkLength
        pomodoroShortBreakLength = other.pomodoroShortBreakLength
        pomodoroLongBreakLength = other.pomodoroLongBreakLength
        fiftytwoSeventeenWorkLength = other.fiftytwoSeventeenWorkLength
        fiftytwoSeventeenBreakLength = other.fiftytwoSeventeenBreakLength
        countdownLength = other.countdownLength
        ultradianWorkLength = other.ultradianWorkLength
        ultradianBreakLength = other.ultradianBreakLength
        microsprintWorkLength = other.microsprintWorkLength
        microsprintBreakLength = other.microsprintBreakLength
    }

    /// Every field as one comparable value, so a single .onChange can watch them all.
    /// Add new fields here too.
    var allFields: [AnyHashable] {
        [username, backgroundName, fontName, onboarded, pomodoroStyle,
         animedoroWorkLength, animedoroWatchLength,
         pomodoroWorkLength, pomodoroShortBreakLength, pomodoroLongBreakLength,
         fiftytwoSeventeenWorkLength, fiftytwoSeventeenBreakLength,
         countdownLength,
         ultradianWorkLength, ultradianBreakLength,
         microsprintWorkLength, microsprintBreakLength]
    }
}

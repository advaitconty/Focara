//
//  DataTypes.swift
//  Focara
//
//  Created by Advait Contractor on 7/12/26.
//

import Foundation
import SwiftData

// Get preferred pomodoro timer style
enum PomodoroStyle: Codable {
    case animedoro, pomodoro, countdown, fiftytwo17, ultradian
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
    
    init(username: String, backgroundName: String, fontName: String, onboarded: Bool, pomodoroStyle: PomodoroStyle, animedoroWorkLength: Int, animedoroWatchLength: Int, pomodoroWorkLength: Int, pomodoroShortBreakLength: Int, pomodoroLongBreakLength: Int, fiftytwoSeventeenWorkLength: Int, fiftytwoSeventeenBreakLength: Int, countdownLength: Int, ultradianWorkLength: Int, ultradianBreakLength: Int, microsprintWorkLength: Int, microsprintBreakLength: Int) {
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
    
}

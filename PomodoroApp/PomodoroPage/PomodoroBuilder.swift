//
//  PomodoroBuilder.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 1.12.2025.
//

import UIKit

final class PomodoroBuilder {
    static func make(pomodoro: PomodoroTimers) -> PomodoroViewController {
        let vc = PomodoroViewController()
        vc.viewModel = PomodoroViewModel(pomodoro: pomodoro)
        return vc
    }
}

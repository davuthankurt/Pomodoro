//
//  PomodoroBuilder.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 1.12.2025.
//

import UIKit
import CoreData

final class PomodoroBuilder {
    static func make(pomodoro: PomodoroTimers, context: NSManagedObjectContext) -> PomodoroViewController {
        let vc = PomodoroViewController()
        vc.viewModel = PomodoroViewModel(pomodoro: pomodoro, context: context)
        return vc
    }
}

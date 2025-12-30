//
//  TimerPickerBuilder.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 5.12.2025.
//
import UIKit
import CoreData

final class TimerPickerBuilder {
    static func make(pomodoro: PomodoroTimers, timerMode: Bool, context: NSManagedObjectContext) -> TimerPickerViewController {
        let vc = TimerPickerViewController()
        vc.viewModel = TimerPickerViewModel(pomodoro: pomodoro, timerMode: timerMode, context: context)
        
        return vc
    }
}

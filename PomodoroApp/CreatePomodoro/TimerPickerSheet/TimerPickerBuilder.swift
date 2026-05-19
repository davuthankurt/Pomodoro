//
//  TimerPickerBuilder.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 5.12.2025.
//
import UIKit
import CoreData

final class TimerPickerBuilder {
    static func make(timerMode: Bool, initialMinutes: Int) -> TimerPickerViewController {
        let vc = TimerPickerViewController()
        vc.viewModel = TimerPickerViewModel(timerMode: timerMode, initialMinutes: initialMinutes)
        
        return vc
    }
}

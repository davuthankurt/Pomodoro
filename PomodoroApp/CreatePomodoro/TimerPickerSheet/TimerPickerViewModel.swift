//
//  TimerPickerViewModel.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 5.12.2025.
//

import Foundation
import CoreData

final class TimerPickerViewModel: TimerPickerViewModelProtocol {
    
    var onTimerSelected: ((Int) -> Void)?
    
    var minutes: [Int] {
        return timerMode ? Array(1...180) : Array(1...60)
    }
    
    var delegate: TimerPickerViewModelDelegate?
    var timerMode: Bool
    var selectedRow: Int
    
    init(timerMode: Bool, initialMinutes: Int) {
        self.timerMode = timerMode
        self.selectedRow = initialMinutes - 1
    }
    
    func setUIComponentValues() {
        let title = timerMode ? "Pomodoro" : "Break"
        let value = Int64(minutes[selectedRow])
        notify(.setUIComponentValues(title, value))
    }
    
    func doneAction() {
        onTimerSelected?(minutes[selectedRow])
    }
    
    func notify(_ output: TimerPickerViewModelOutput) {
        delegate?.handleViewModelOutput(output)
    }
}

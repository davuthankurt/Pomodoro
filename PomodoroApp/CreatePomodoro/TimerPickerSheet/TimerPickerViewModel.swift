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
        return timerMode
            ? Array(0...180)
            : Array(0...60)
    }
    
    var delegate: TimerPickerViewModelDelegate?
    var timerMode: Bool
    let context: NSManagedObjectContext
    var pomodoro: PomodoroTimers
    var selectedRow: Int = 0
    
    init(pomodoro: PomodoroTimers, timerMode: Bool, context: NSManagedObjectContext) {
        self.timerMode = timerMode
        self.context = context
        self.pomodoro = pomodoro
    }
    
    func setUIComponentValues(){
        if timerMode {
            notify(.setUIComponentValues("Pomodoro", pomodoro.pomodoroTime))
        } else {
            notify(.setUIComponentValues("Break", pomodoro.breakTime))
        }
    }
    
    func doneAction() {
        if timerMode {
            pomodoro.pomodoroTime = Int64(minutes[selectedRow])
        } else {
            pomodoro.breakTime = Int64(minutes[selectedRow])
        }
        onTimerSelected?(minutes[selectedRow])
    }
    
    func getMinutesRow(_ row: Int) -> Int {
        return minutes[row]
    }
    func notify(_ output: TimerPickerViewModelOutput) {
        delegate?.handleViewModelOutput(output)
    }
}

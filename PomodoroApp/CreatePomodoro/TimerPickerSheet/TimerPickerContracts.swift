//
//  TimerPickerContracts.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 5.12.2025.
//

import Foundation

protocol TimerPickerViewModelProtocol {
    var delegate: TimerPickerViewModelDelegate? { get set }
    var timerMode: Bool { get }
    var minutes: [Int] { get }
    var selectedRow: Int { get set }
    var onTimerSelected: ((Int) -> Void)? { get set }
    func getMinutesRow(_ row: Int) -> Int
    func setUIComponentValues()
    func doneAction()
}

enum TimerPickerViewModelOutput {
    case setUIComponentValues(String, Int64)
}
protocol TimerPickerViewModelDelegate: AnyObject {
    func handleViewModelOutput(_ output: TimerPickerViewModelOutput)
}

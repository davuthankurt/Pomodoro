//
//  PomodoroContracts.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 1.12.2025.
//

import Foundation

protocol PomodoroViewModelProtocol {
    var delegate: PomodoroViewModelDelegate? { get set }
    var breakOrPomodoro: Bool { get set }
    func start()
    func pause()
    func restart()
    func stop()
    func setupInitialTimer()
    func getDuration() -> TimeInterval
    func getRepeatLeft() -> Int
    func buttonStateReset()
    func getPetImage() -> String
//    func checkMissedDays()
    func markTodayAsCompleted()
    var isPomodoroStarted: Bool { get }
}

enum PomodoroViewModelOutput {
    case updateTimerDisplay(String)
    case timerDidFinish(Int)
    case buttonState(Bool)
    case petUpdate
}

protocol PomodoroViewModelDelegate: AnyObject {
    func handleViewModelOutput(_ output: PomodoroViewModelOutput)
}

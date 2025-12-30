//
//  PomodoroContracts.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 1.12.2025.
//

protocol PomodoroViewModelProtocol {
    var delegate: PomodoroViewModelDelegate? { get set }
    func start()
    func setupInitialTimer()
}

enum PomodoroViewModelOutput {
    case updateTimerDisplay(String)
    case timerDidFinish
}

protocol PomodoroViewModelDelegate: AnyObject {
    func handleViewModelOutput(_ output: PomodoroViewModelOutput)
}

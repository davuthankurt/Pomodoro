//
//  PomodoroViewModel.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 1.12.2025.
//

import Foundation

final class PomodoroViewModel: PomodoroViewModelProtocol {
    var delegate: PomodoroViewModelDelegate?
    
    var pomodoro: PomodoroTimers
    private var timer: Timer?
    private var endDate: Date?
    
    init(pomodoro: PomodoroTimers) {
        self.pomodoro = pomodoro
    }
    
    func setupInitialTimer() {
        let totalSeconds = Int(pomodoro.pomodoroTime * 60)
        let timeString = formatTime(seconds: totalSeconds)
        notify(.updateTimerDisplay(timeString))
    }
    
    func start() {
        let duration = TimeInterval(pomodoro.pomodoroTime * 60)
        endDate = Date().addingTimeInterval(duration)
        startTimerTick()
    }

    func stop() {
        timer?.invalidate()
        timer = nil
        endDate = nil
    }

    private func startTimerTick() {
        timer?.invalidate()
        updateTimerDisplay()
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            self?.updateTimerDisplay()
        }
    }

    private func updateTimerDisplay() {
        guard let endDate = endDate else { return }
        
        let remaining = max(0, endDate.timeIntervalSinceNow)
        let remainingSeconds = Int(ceil(remaining))
        
        let timeString = formatTime(seconds: remainingSeconds)
        notify(.updateTimerDisplay(timeString))
        
        if remainingSeconds <= 0 {
            stop()
            notify(.timerDidFinish)
        }
    }
    
    private func formatTime(seconds: Int) -> String {
        let hour = seconds / 3600
        let remainingMin = seconds - hour * 3600
        let minutes = remainingMin / 60
        let secs = seconds % 60
        return String(format: "%02d:%02d:%02d",hour, minutes, secs)
    }
    
    func notify(_ output: PomodoroViewModelOutput) {
        delegate?.handleViewModelOutput(output)
    }
}

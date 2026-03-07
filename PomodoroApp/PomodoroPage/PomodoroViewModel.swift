//
//  PomodoroViewModel.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 1.12.2025.
//

import Foundation
import CoreData

final class PomodoroViewModel: PomodoroViewModelProtocol {

    var delegate: PomodoroViewModelDelegate?
    
    var pomodoro: PomodoroTimers
    let context: NSManagedObjectContext
    
    private var timer: Timer?
    private var endDate: Date?
    
    let calendar = Calendar.current
    let today = Calendar.current.startOfDay(for: Date())
    
    private var isRestartActive = false
    
    private var remainingSecondsWhenPaused: Double = 0
    private var isPaused = false
    
    var breakOrPomodoro: Bool = false
    var timerToWorkWith: Int?
    
    private var lastDisplayedTime = ""
    
    init(pomodoro: PomodoroTimers, context: NSManagedObjectContext) {
        self.pomodoro = pomodoro
        self.context = context
    }
    
    func setupInitialTimer() {
        
        if !breakOrPomodoro {
            timerToWorkWith = Int(pomodoro.pomodoroTime * 60)
        } else {
            timerToWorkWith = Int(pomodoro.breakTime * 60)
        }
        guard let timerToWorkWith else { return }
        let timeString = formatTime(seconds: timerToWorkWith)
        notify(.petUpdate)
        notify(.updateTimerDisplay(timeString))
    }
    
    func start() {
        guard let timerToWorkWith else { return }
        
        if isPaused {
            endDate = Date().addingTimeInterval(remainingSecondsWhenPaused)
            remainingSecondsWhenPaused = 0
            isPaused = false
        } else if endDate == nil || endDate!.timeIntervalSinceNow <= 0 {
            
            let fullDuration = TimeInterval(timerToWorkWith)
            endDate = Date().addingTimeInterval(fullDuration)
        }
            
        isRestartActive = true
        notify(.buttonState(isRestartActive))
        startTimerTick()
    }
        
    func pause() {
        guard let end = endDate, timer != nil else { return }
            
        remainingSecondsWhenPaused = end.timeIntervalSinceNow
        if remainingSecondsWhenPaused < 0 { remainingSecondsWhenPaused = 0 }
            
        stop()
        isPaused = true
        isRestartActive = false
        notify(.buttonState(isRestartActive))
    }
        
    func restart() {
        stop()
        remainingSecondsWhenPaused = 0
        isPaused = false
        endDate = nil
        isRestartActive = false
        setupInitialTimer()
        notify(.buttonState(isRestartActive))
    }
    
    func stop() {
        timer?.invalidate()
        timer = nil
        endDate = nil
        lastDisplayedTime = ""
    }
    
    func getDuration() -> TimeInterval {
        guard let timerToWorkWith else { return TimeInterval() }
        if isPaused {
            return remainingSecondsWhenPaused
        }
        guard let end = endDate else {
            return TimeInterval(timerToWorkWith)
        }
        return max(0, end.timeIntervalSinceNow)
    }
    
    func getRepeatLeft() -> Int {
        let yesterday = calendar.date(byAdding: .day, value: -1, to: today)!
        
        if pomodoro.lastCheckedDate != yesterday {
            pomodoro.currentRepeat = pomodoro.repeatCount
        }
        return Int(pomodoro.currentRepeat)
    }
    
    func getContainerState() -> Bool {
        return isRestartActive
    }
    
    func buttonStateReset() {
        isRestartActive = false
        notify(.buttonState(isRestartActive))
    }
    
    private func startTimerTick() {
        timer?.invalidate()
        timer = nil
        
        timer = Timer.scheduledTimer(withTimeInterval: 0.2, repeats: true) { [weak self] _ in
            guard let self, let endDate = endDate else { return }
            
            let remaining = max(0, endDate.timeIntervalSinceNow)
            let remainingSeconds = Int(ceil(remaining))
            
            let timeString = formatTime(seconds: remainingSeconds)
            
            if lastDisplayedTime != timeString {
                lastDisplayedTime = timeString
                notify(.updateTimerDisplay(timeString))
            }
            
            if remainingSeconds <= 0 {
                stop()
                if !breakOrPomodoro {
                    pomodoro.currentRepeat = max(0, pomodoro.currentRepeat - 1)
                }
                notify(.timerDidFinish(Int(pomodoro.currentRepeat)))
            }
        }
        
        guard let timer else { return }
        RunLoop.current.add(timer, forMode: .common)
        timer.fire()
    }
    
    private func formatTime(seconds: Int) -> String {
        let hour = seconds / 3600
        let remainingMin = seconds - hour * 3600
        let minutes = remainingMin / 60
        let secs = seconds % 60
        return String(format: "%02d:%02d:%02d",hour, minutes, secs)
    }
    
    func getPetImage() -> String {
        guard let pet = pomodoro.petModel else { return "" }
        print(pomodoro.happiness)
        if breakOrPomodoro {
            return pet.sleeping
        } else {
            switch pomodoro.happiness {
            case -1:
                return pet.sad
            case 0:
                return pet.normal
            case 1:
                return pet.happy
            default:
                return pet.normal
            }
        }
    }
    
    func checkMissedDays() {

        let today = calendar.startOfDay(for: Date())
        let yesterday = calendar.date(byAdding: .day, value: -1, to: today)!

        guard let schedule = pomodoro.schedule else { return }

        guard let lastChecked = pomodoro.lastCheckedDate else {
            pomodoro.lastCheckedDate = yesterday
            return
        }

        if lastChecked >= yesterday { return }

        var date = calendar.date(byAdding: .day, value: 1, to: lastChecked)!

        while date <= yesterday {

            let weekday = calendar.component(.weekday, from: date)
            let idx = (weekday == 1) ? 6 : weekday - 2

            if idx >= 0, idx < schedule.count, schedule[idx] {

                let wasCompleted = pomodoro.completionHistory?[date] ?? false

                if !wasCompleted {
                    pomodoro.happiness = max(-1, pomodoro.happiness - 1)
                }
            }
            date = calendar.date(byAdding: .day, value: 1, to: date)!
        }
        pomodoro.lastCheckedDate = yesterday
        updatePet()
    }
    
    func markTodayAsCompleted() {
        let today = Calendar.current.startOfDay(for: Date())
        
        if pomodoro.completionHistory == nil {
            pomodoro.completionHistory = [:]
        }
        
        if pomodoro.completionHistory?[today] == true {
            return
        } else {
            pomodoro.happiness = min(1, pomodoro.happiness + 1)
            pomodoro.completionHistory?[today] = true
            updatePet()
        }
    }
    
    func updatePet() {
        do {
            try context.save()
            notify(.petUpdate)
        } catch {
            print("Core Data save error: \(error)")
        }
    }
    
    func notify(_ output: PomodoroViewModelOutput) {
        delegate?.handleViewModelOutput(output)
    }
}

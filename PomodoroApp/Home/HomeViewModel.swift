//
//  HomeViewModel.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 16.11.2025.
//
import Foundation
import CoreData
import RevenueCat

final class HomeViewModel: HomeViewModelProtocol {
    
    weak var delegate: HomeViewModelDelegate?
    var pomodoroList = [PomodoroTimers] ()
    let context: NSManagedObjectContext
    let userDefaults = UserDefaults.standard
    let calendar = Calendar.current
    
    init(context: NSManagedObjectContext) {
        self.context = context
    }
    
    func loadData() {
        if !userDefaults.bool(forKey: "NormalLaunch") {
//            _ = PomodoroTimers(context: context, name: "Pomodoro", pomodoroTime: 25, breakTime: 5, repeatCount: 1)
            _ = PomodoroTimers(context: context, name: "Pomodoro")
            do {
                try context.save()
            } catch {
                print(error.localizedDescription)
            }
            userDefaults.set(true, forKey: "NormalLaunch")
        }
        
        
        do {
            let request: NSFetchRequest<PomodoroTimers> = PomodoroTimers.fetchRequest()
            
            let sortDescriptor = NSSortDescriptor(keyPath: \PomodoroTimers.createdAt, ascending: true)
            request.sortDescriptors = [sortDescriptor]
            
            pomodoroList = try context.fetch(request)
//            pomodoroList = try context.fetch(PomodoroTimers.fetchRequest())
            checkMissedDays()
            notify(.fetchRecordClasses)
        } catch {
            print(error.localizedDescription)
        }
    }
    
    func numberOfItemsInSection(section: Int) -> Int {
        return pomodoroList.count
    }
    
    func cellForItemAt(indexPath: IndexPath) -> PomodoroTimers{
        let pomodoro = pomodoroList[indexPath.item]
        return pomodoro
    }
    
    func didSelectItemAt(indexPath: IndexPath) {
        if indexPath.item > 0 && !SubscriptionManager.shared.isPremium {
            delegate?.navigate(to: .paywall)
        } else {
            delegate?.navigate(to: .pomodoro(pomodoroList[indexPath.item]))
        }
    }
    
    func deleteItem(index: IndexPath) {
        let pomodoroToRemove = pomodoroList[index.item]
        context.delete(pomodoroToRemove)
        
        do {
            try context.save()
        } catch {
            print(error.localizedDescription)
        }
        loadData()
    }
    
    func editItemAt(indexPath: IndexPath) {
        delegate?.navigate(to: .createPmd(pomodoroList[indexPath.item], true))
    }
    
    func premiumAction() {
        delegate?.navigate(to: .paywall)
    }
    
    func moveToCreatePmd() {
//        delegate?.navigate(to: .createPmd(nil, false))
        if SubscriptionManager.shared.isPremium || pomodoroList.count < 1 {
            delegate?.navigate(to: .createPmd(nil, false))
        } else {
            delegate?.navigate(to: .paywall)
        }
    }
    
    func todaysTasks() -> [TaskCardPresentation] {
        let weekday = calendar.component(.weekday, from: Date())
        let todayIndex = (weekday == 1) ? 6 : weekday - 2
        
        return pomodoroList.enumerated().compactMap { (index, pomodoro) -> TaskCardPresentation? in
            
            guard let schedule = pomodoro.schedule,
                  schedule.indices.contains(todayIndex),
                  schedule[todayIndex] else { return nil }
            
            return TaskCardPresentation(
                id: pomodoro.objectID,
                title: pomodoro.name ?? "Untitled",
                pomodoroText: "\(getTime(min: pomodoro.pomodoroTime)) x \(pomodoro.repeatCount)",
                breakText: "\(getTime(min: pomodoro.breakTime))",
                petImageName: pomodoro.petModel?.normal ?? "rabbit_normal",
                happinessText: Happiness(rawValue: Int(pomodoro.happiness))?.title ?? "Normal",
                streak: getLast5History(for: pomodoro),
                dateText: formatDate(pomodoro.createdAt),
                isLocked: (index > 0 && !SubscriptionManager.shared.isPremium)
//                isLocked: false
            )
        }
    }
    
    private func getLast5History(for pomodoro: PomodoroTimers) -> [(date: Date, completed: Bool)] {
        guard let historyDict = pomodoro.completionHistory else { return [] }
        
        let sorted = historyDict.sorted { $0.key < $1.key }
        let last5 = Array(sorted.suffix(5))
        
        return last5.map { ($0.key, $0.value) }.reversed()
    }

    private func formatDate(_ date: Date?) -> String {
        guard let date = date else { return "" }
        let formatter = DateFormatter()
        formatter.dateFormat = "dd.MM.yy"
        return formatter.string(from: date)
    }

    private func getTime(min: Int64) -> String {
        if min < 60 {
            return String(format: "%d:00 m", min)
        } else {
            let hours = min / 60
            let minutes = min % 60
            return String(format: "%dh : %02dm", hours, minutes)
        }
    }
    
    func checkMissedDays() {
        let today = calendar.startOfDay(for: Date())
        guard let yesterday = calendar.date(byAdding: .day, value: -1, to: today) else { return }
        
        for pomodoro in pomodoroList {
            if let currentRepeatResetChecker = pomodoro.lastCheckedDate, !calendar.isDate(currentRepeatResetChecker, inSameDayAs: Date()) {
                pomodoro.currentRepeat = pomodoro.repeatCount
            }
            
            guard let schedule = pomodoro.schedule, !schedule.isEmpty else { continue }
            
            let lastChecked = pomodoro.lastCheckedDate ?? calendar.startOfDay(for: pomodoro.createdAt ?? Date.distantPast)
            
            if lastChecked >= yesterday { continue }
            
            var currentDate = calendar.date(byAdding: .day, value: 1, to: lastChecked)!
            
            while currentDate <= yesterday {
                let weekday = calendar.component(.weekday, from: currentDate)
                let scheduleIndex = (weekday == 1) ? 6 : weekday - 2
                
                if scheduleIndex >= 0 && scheduleIndex < schedule.count && schedule[scheduleIndex] {
                    let wasCompleted = pomodoro.completionHistory?[currentDate] ?? false
                    
                    if !wasCompleted {
                        pomodoro.happiness = max(-1, pomodoro.happiness - 1)
                        pomodoro.completionHistory?[currentDate] = false
                    }
                }
                currentDate = calendar.date(byAdding: .day, value: 1, to: currentDate)!
            }
            
            pomodoro.lastCheckedDate = yesterday
        }
        
        do {
            try context.save()
//            print("checkMissedDays: Kaydedildi")
        } catch {
            print("checkMissedDays save error: \(error.localizedDescription)")
        }
    }
    
    func notify(_ output: HomeViewModelOutput) {
        delegate?.handleViewModelOutput(output)
    }
}

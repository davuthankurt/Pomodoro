//
//  CreatePmdViewModel.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 2.12.2025.
//
import Foundation
import CoreData
import RevenueCat

final class CreatePmdViewModel: CreatePmdViewModelProtocol {

    var delegate: CreatePmdViewModelDelegate?
    let context: NSManagedObjectContext
    var pomodoro: PomodoroTimers?
    let values = Array(1...20)
    var selectedRepeatCount: Int = 1
    var shouldSave = false
    let defaultScheduleArr = [false, false, false, false, false, false, false]
    var editMode: Bool?
    var tempPomodoroTime: Int64 = 25
    var tempBreakTime: Int64 = 5
    var tempSchedule: [Bool] = [false, false, false, false, false, false, false]
    var tempPetModel: PetModel = .rabbit
    
    init(context: NSManagedObjectContext) {
        self.context = context
    }
    
    func getValuesCount() -> Int {
        return values.count
    }
    func selectedRepeat(_ row: Int) -> Int {
        return values[row]
    }
    func setSelectedRepeatCount(for row: Int) {
        selectedRepeatCount = values[row]
    }
    
    func doneAction(name: String) {
        guard let pomodoro = pomodoro,
              let editMode else { return }
        
        pomodoro.name = name
        pomodoro.repeatCount = Int64(selectedRepeatCount)
        pomodoro.currentRepeat = Int64(selectedRepeatCount)
        pomodoro.pomodoroTime = tempPomodoroTime
        pomodoro.breakTime = tempBreakTime
        pomodoro.schedule = tempSchedule
        pomodoro.petModel = tempPetModel
        
        do {
            try self.context.save()
        } catch {
            print(error.localizedDescription)
        }
        shouldSave = true
    }
    
    func deleteItem() {
        guard let pomodoro,
              let editMode else { return }
        
        if editMode { return }
        
        if !shouldSave {
            context.delete(pomodoro)
            do {
                try context.save()
            } catch {
                print(error.localizedDescription)
            }
        }
    }
    
    func updateTimeLabels() {
        guard let pomodoro = pomodoro else { return }
        
        tempPomodoroTime = pomodoro.pomodoroTime == 0 ? 25 : pomodoro.pomodoroTime
        tempBreakTime = pomodoro.breakTime == 0 ? 5 : pomodoro.breakTime
        selectedRepeatCount = Int(pomodoro.repeatCount == 0 ? 1 : pomodoro.repeatCount)
        tempPetModel = pomodoro.petModel ?? .rabbit
        tempSchedule = pomodoro.schedule ?? defaultScheduleArr
        
        let petIndex = IndexPath(item: PetModel.allCases.firstIndex(of: tempPetModel) ?? 0, section: 0)
        
        notify(.updateLabels(
            pomodoro: Int(tempPomodoroTime),
            breakTime: Int(tempBreakTime),
            name: pomodoro.name ?? "",
            repeatCount: Int64(selectedRepeatCount),
            petIndex: petIndex,
            schedule: tempSchedule
        ))
    }
    
    func scheduleButtonAction(index: Int, isSelected: Bool) {
        var schedule = tempSchedule
        schedule[index] = isSelected
        tempSchedule = schedule
        
        notify(.updateSchedule(schedule: schedule))
    }
    
    func cellForItemAt(index: IndexPath) -> PetModel {
        let petList = PetModel.allCases
        
        return petList[index.item]
    }
    
    func didSelectItemAt(index: IndexPath) {
        let selectedPet = PetModel.allCases[index.item]
        tempPetModel = selectedPet
    }
    
    func shouldSelectItemAt(indexPath: IndexPath) -> Bool {
        if indexPath.item == 0 {
            return true
        }
            
        if !SubscriptionManager.shared.isPremium {
            delegate?.navigate(to: .paywall)
            return false
        }
        return true
    }
    
    func isDoneEnabled(name: String?) -> Bool {
        let isNameEmpty = (name ?? "").trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        let isScheduleEmpty = tempSchedule == defaultScheduleArr
        return !isNameEmpty && !isScheduleEmpty
    }
    
    func notify(_ output: CreatePmdViewModelOutput) {
        delegate?.handleViewModelOutputs(output)
    }
}

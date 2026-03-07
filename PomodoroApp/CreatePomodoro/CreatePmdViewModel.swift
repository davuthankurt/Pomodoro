//
//  CreatePmdViewModel.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 2.12.2025.
//
import Foundation
import CoreData

final class CreatePmdViewModel: CreatePmdViewModelProtocol {    

    var delegate: CreatePmdViewModelDelegate?
    let context: NSManagedObjectContext
    var pomodoro: PomodoroTimers?
    let values = Array(1...20)
    var selectedRepeatCount: Int = 1
    var shouldSave = false
    let defaultScheduleArr = [false, false, false, false, false, false, false]
    var editMode: Bool?
    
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
        pomodoro?.name = name
        pomodoro?.repeatCount = Int64(selectedRepeatCount)
        pomodoro?.currentRepeat = Int64(selectedRepeatCount)
        pomodoro?.happiness = 1
        pomodoro?.createdAt = Calendar.current.startOfDay(for: Date())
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
        guard let pomodoro else { return }
        if pomodoro.repeatCount == 0 {
            pomodoro.repeatCount = 1
        }
        
        let schedule = pomodoro.schedule ?? defaultScheduleArr
        
        guard let currentPet = pomodoro.petModel,
              let index = PetModel.allCases.firstIndex(of: currentPet) else { return }
        
        let indexPath = IndexPath(item: index, section: 0)
        
        notify(.updateLabels(
            pomodoro: pomodoro.pomodoroTime,
            breakTime: pomodoro.breakTime,
            name: pomodoro.name ?? "",
            repeatCount: pomodoro.repeatCount,
            petIndex: indexPath,
            schedule: schedule
        ))
    }
    
    func scheduleButtonAction(index: Int, isSelected: Bool) {
        var schedule = pomodoro?.schedule ?? defaultScheduleArr
        schedule[index] = isSelected
        pomodoro?.schedule = schedule
    }
    
    func cellForItemAt(index: IndexPath) -> PetModel {
        let petList = PetModel.allCases
        
        return petList[index.item]
    }
    
    func didSelectItemAt(index: IndexPath) {
        let selectedPet = PetModel.allCases[index.item]
        pomodoro?.petModel = selectedPet
    }

    
    func notify(_ output: CreatePmdViewModelOutput) {
        delegate?.handleViewModelOutputs(output)
    }
}

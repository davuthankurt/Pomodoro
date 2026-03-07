//
//  HomeViewModel.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 16.11.2025.
//
import Foundation
import CoreData

final class HomeViewModel: HomeViewModelProtocol {
    
    weak var delegate: HomeViewModelDelegate?
    var pomodoroList = [PomodoroTimers] ()
    let context: NSManagedObjectContext
    
    init(context: NSManagedObjectContext) {
        self.context = context
    }
    
    func loadData() {
        do {
            pomodoroList = try context.fetch(PomodoroTimers.fetchRequest())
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
        delegate?.navigate(to: .pomodoro(pomodoroList[indexPath.item]))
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
    
    func settingsAction() {
        delegate?.navigate(to: .settings)
    }
    
    func moveToCreatePmd() {
        delegate?.navigate(to: .createPmd(nil, false))
    }
    func notify(_ output: HomeViewModelOutput) {
        delegate?.handleViewModelOutput(output)
    }
}

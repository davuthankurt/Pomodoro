//
//  HomeContracts.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 16.11.2025.
//

import Foundation
import CoreData

protocol HomeViewModelProtocol {
    var delegate: HomeViewModelDelegate? { get set }
    var pomodoroList: [PomodoroTimers] { get }
    var context: NSManagedObjectContext { get }
    func numberOfItemsInSection(section: Int) -> Int
    func cellForItemAt(indexPath: IndexPath) -> PomodoroTimers
    func didSelectItemAt(indexPath: IndexPath)
    func loadData()
    func deleteItem(index: IndexPath)
    func moveToCreatePmd()
    func editItemAt(indexPath: IndexPath)
    func premiumAction()
    func todaysTasks() -> [TaskCardPresentation]
}

enum HomeViewModelOutput {
    case fetchRecordClasses
}


enum HomeViewRoute {
    case createPmd(PomodoroTimers?, Bool)
    case pomodoro(PomodoroTimers)
    case paywall
}

protocol HomeViewModelDelegate: AnyObject {
    func handleViewModelOutput(_ output: HomeViewModelOutput)
    func navigate(to route: HomeViewRoute)
}

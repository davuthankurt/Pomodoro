//
//  CreatePmdContracts.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 2.12.2025.
//
import Foundation
import CoreData

protocol CreatePmdViewModelProtocol {
    var delegate: CreatePmdViewModelDelegate? { get set }
    var context: NSManagedObjectContext { get }
    var pomodoro: PomodoroTimers? { get }
    var values: [Int] { get }
    var tempPomodoroTime: Int64 { get set }
    var tempBreakTime: Int64 { get set }
    var selectedRepeatCount: Int { get }
    func getValuesCount() -> Int
    func selectedRepeat(_ row: Int) -> Int
    func setSelectedRepeatCount(for row: Int)
    func doneAction(name: String)
    func deleteItem()
    func updateTimeLabels()
    func cellForItemAt(index: IndexPath) -> PetModel
    func didSelectItemAt(index: IndexPath)
    func scheduleButtonAction(index: Int, isSelected: Bool)
    func isDoneEnabled(name: String?) -> Bool
    func shouldSelectItemAt(indexPath: IndexPath) -> Bool
}


enum CreatePmdViewModelOutput {
    case updateLabels(pomodoro: Int, breakTime: Int, name: String, repeatCount: Int64, petIndex: IndexPath, schedule: [Bool])
    case updateSchedule(schedule: [Bool])
}

enum CreatePmdRoute {
    case paywall
}
protocol CreatePmdViewModelDelegate: AnyObject {
    func handleViewModelOutputs(_ output: CreatePmdViewModelOutput)
    func navigate(to route: CreatePmdRoute)
}

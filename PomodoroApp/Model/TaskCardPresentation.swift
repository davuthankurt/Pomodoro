//
//  TaskCardModel.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 20.04.2026.
//
import Foundation
import CoreData

struct TaskCardPresentation {
    let id: NSManagedObjectID
    let title: String
    let pomodoroText: String
    let breakText: String
    let petImageName: String
    let happinessText: String
    let streak: [(date: Date, completed: Bool)]
    let dateText: String
    var isLocked: Bool
}

enum Happiness: Int {

    case sad = -1
    case normal = 0
    case happy = 1

    var title: String {
        switch self {
        case .sad: return "Sad"
        case .normal: return "Normal"
        case .happy: return "Happy"
        }
    }
}

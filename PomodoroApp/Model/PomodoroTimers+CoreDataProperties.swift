//
//  PomodoroTimers+CoreDataProperties.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 23.02.2026.
//
//

public import Foundation
public import CoreData


public typealias PomodoroTimersCoreDataPropertiesSet = NSSet

extension PomodoroTimers {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<PomodoroTimers> {
        return NSFetchRequest<PomodoroTimers>(entityName: "PomodoroTimers")
    }

    @NSManaged public var breakTime: Int64
    @NSManaged public var completionHistory: Dictionary<Date, Bool>?
    @NSManaged public var createdAt: Date?
    @NSManaged public var currentRepeat: Int64
    @NSManaged public var happiness: Int16
    @NSManaged public var name: String?
    @NSManaged public var pet: String?
    @NSManaged public var pomodoroTime: Int64
    @NSManaged public var repeatCount: Int64
    @NSManaged public var schedule: [Bool]?
    @NSManaged public var lastCheckedDate: Date?

}

extension PomodoroTimers : Identifiable {
    var petModel: PetModel? {
        get { pet.flatMap { PetModel(rawValue: $0) } }
        set { pet = newValue?.rawValue }
    }
}

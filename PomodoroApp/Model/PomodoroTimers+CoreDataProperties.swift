//
//  PomodoroTimers+CoreDataProperties.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 7.05.2026.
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
    @NSManaged public var completionHistory: [Date: Bool]?
    @NSManaged public var createdAt: Date?
    @NSManaged public var currentRepeat: Int64
    @NSManaged public var happiness: Int16
    @NSManaged public var lastCheckedDate: Date?
    @NSManaged public var name: String?
    @NSManaged public var pet: String?
    @NSManaged public var pomodoroTime: Int64
    @NSManaged public var repeatCount: Int64
    @NSManaged public var schedule: [Bool]?

}

extension PomodoroTimers : Identifiable {
    var petModel: PetModel? {
        get { pet.flatMap { PetModel(rawValue: $0) } }
        set { pet = newValue?.rawValue }
    }
}

extension PomodoroTimers {
    convenience init(
        context: NSManagedObjectContext,
        name: String,
    ) {
        self.init(context: context)
        self.name = name
        self.repeatCount = 1
        self.currentRepeat = 1
        self.happiness = 0
        self.petModel = .rabbit
        self.schedule = [true, true, true, true, true, true, true]
    }
}

extension PomodoroTimers {
    public override func awakeFromInsert() {
        super.awakeFromInsert()
        self.pomodoroTime = 25
        self.breakTime = 5
        self.completionHistory = [:]
        self.happiness = 0
        let today = Calendar.current.startOfDay(for: Date())
//        self.createdAt = Calendar.current.startOfDay(for: Date())
        self.createdAt = Date()
        self.lastCheckedDate = Calendar.current.date(byAdding: .day, value: -1, to: today)!
    }
}

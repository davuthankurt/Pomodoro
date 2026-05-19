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
    @NSManaged public var completionHistory: NSDictionary?
    @NSManaged public var createdAt: Date?
    @NSManaged public var currentRepeat: Int64
    @NSManaged public var happiness: Int16
    @NSManaged public var lastCheckedDate: Date?
    @NSManaged public var name: String?
    @NSManaged public var pet: String?
    @NSManaged public var pomodoroTime: Int64
    @NSManaged public var repeatCount: Int64
    @NSManaged public var schedule: NSArray?

}

extension PomodoroTimers : Identifiable {

}

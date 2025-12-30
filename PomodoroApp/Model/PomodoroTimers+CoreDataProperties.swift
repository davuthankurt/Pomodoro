//
//  PomodoroTimers+CoreDataProperties.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 6.12.2025.
//
//

import Foundation
import CoreData


extension PomodoroTimers {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<PomodoroTimers> {
        return NSFetchRequest<PomodoroTimers>(entityName: "PomodoroTimers")
    }

    @NSManaged public var breakTime: Int64
    @NSManaged public var name: String?
    @NSManaged public var pet: String?
    @NSManaged public var pomodoroTime: Int64
    @NSManaged public var repeatCount: Int64

}

extension PomodoroTimers : Identifiable {

}

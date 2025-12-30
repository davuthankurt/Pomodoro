//
//  CreatePmdBuilder.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 2.12.2025.
//

import UIKit
import CoreData

final class CreatePmdBuilder {
    static func make(pomodoro: PomodoroTimers?, editMode: Bool, context: NSManagedObjectContext) -> CreatePmdViewController {
        let vc = CreatePmdViewController()
        let vm = CreatePmdViewModel(context: context)
        
        if pomodoro != nil {
            vm.pomodoro = pomodoro
        } else {
            let newPomodoro = PomodoroTimers(context: context)
            vm.pomodoro = newPomodoro
        }
        vm.editMode = editMode
        vc.viewModel = vm
        return vc
    }
}

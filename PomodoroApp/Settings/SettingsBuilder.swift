//
//  SettingsBuilder.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 21.01.2026.
//
import UIKit

final class SettingsBuilder {
    static func make() -> SettingsViewController {
        let vc = SettingsViewController()
        vc.viewModel = SettingsViewModel()
    
        return vc
    }
}

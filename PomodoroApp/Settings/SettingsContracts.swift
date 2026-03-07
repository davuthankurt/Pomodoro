//
//  SettingsContracts.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 21.01.2026.
//

import Foundation

protocol SettingsViewModelProtocol {
    var delegate: SettingsViewModelDelegate? { get set }
}

enum SettingsViewModelOutput {
    
}

protocol SettingsViewModelDelegate {
    func handleViewModelOutput(_ output: SettingsViewModelOutput)
}

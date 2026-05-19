//
//  SettingsContracts.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 21.01.2026.
//

import Foundation

protocol SettingsViewModelProtocol {
    var delegate: SettingsViewModelDelegate? { get set }
    func restore(completion: @escaping (Bool) -> Void)
    func paywallAction()
    func fetchSubscriptionStatus()
}

enum SettingsViewModelOutput {
    case subscriptionStatus(isPremium: Bool)
}

enum SettingsViewRoute {
    case paywall
}

protocol SettingsViewModelDelegate {
    func handleViewModelOutput(_ output: SettingsViewModelOutput)
    func navigate(to route: SettingsViewRoute)
}

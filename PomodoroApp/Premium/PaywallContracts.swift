//
//  PaywallContracts.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 7.04.2026.
//

import Foundation
import RevenueCat

protocol PaywallViewModelProtocol {
    var delegate: PaywallViewModelDelegate? { get set }
    func getOfferings()
    var subPackagesCount: Int? { get }
    func subscriptionButtonAction(_ index: Int)
    func purchase()
    func restore(completion: @escaping (Bool) -> Void)
}

enum PaywallViewModelOutput {
    case fetchedPackages([Package])
    case purchaseStarted
    case purchaseCompleted
    case purchaseFailed
}

protocol PaywallViewModelDelegate: AnyObject {
    func handleViewModelOutputs(_ output: PaywallViewModelOutput)
}

//
//  SettingsViewModel.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 21.01.2026.
//

import Foundation
import RevenueCat

final class SettingsViewModel: SettingsViewModelProtocol {
    var delegate: SettingsViewModelDelegate?
    
    func fetchSubscriptionStatus() {
        Purchases.shared.getCustomerInfo { [weak self] (customerInfo, error) in
            let isPremium = customerInfo?.entitlements["Premium"]?.isActive == true
                
            DispatchQueue.main.async {
                self?.notify(.subscriptionStatus(isPremium: isPremium))
            }
        }
    }
    
    func restore(completion: @escaping (Bool) -> Void) {
        Purchases.shared.restorePurchases { customerInfo, error in
            
            let isActive = customerInfo?.entitlements["Premium"]?.isActive == true
            
            DispatchQueue.main.async {
                if isActive {
                    completion(true)
                } else {
                    completion(false)
                }
            }
        }
    }
    
    func paywallAction() {
        delegate?.navigate(to: .paywall)
    }
    
    func notify(_ output: SettingsViewModelOutput) {
        delegate?.handleViewModelOutput(output)
    }
}

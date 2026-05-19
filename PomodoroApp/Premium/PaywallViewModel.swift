//
//  PaywallViewModel.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 7.04.2026.
//

import Foundation
import RevenueCat

final class PaywallViewModel: PaywallViewModelProtocol {
    
    var delegate: PaywallViewModelDelegate?
    var subPackages: [Package]?
    var subPackagesCount: Int?
    var selectedPackage: Package?
    
    func getOfferings() {
        Purchases.shared.getOfferings { [weak self] (offerings, error) in
            guard let self else { return }
            if let packages = offerings?.current?.availablePackages, !packages.isEmpty {
                subPackages = packages
                subPackagesCount = subPackages?.count
                notify(.fetchedPackages(packages))
            }
        }
    }
    
    func subscriptionButtonAction(_ index: Int) {
        guard let subPackages else { return }
        selectedPackage = subPackages[index]
    }
    
    func purchase() {
        guard let selectedPackage else { return }
        
        notify(.purchaseStarted)
        
        Purchases.shared.purchase(package: selectedPackage) { [weak self] (transaction, customerInfo, error, userCancelled) in
            guard let self else { return }
            
            if let error = error {
                if !userCancelled {
                    print("Purchase error: \(error.localizedDescription)")
                }
                self.notify(.purchaseFailed)
                return
            }
            
            if customerInfo?.entitlements.active["Premium"]?.isActive == true {
                SubscriptionManager.shared.refresh()
                self.notify(.purchaseCompleted)
            } else {
                self.notify(.purchaseFailed)
            }
        }
    }
    
    func restore(completion: @escaping (Bool) -> Void) {
        Purchases.shared.restorePurchases { customerInfo, error in
            let isActive = customerInfo?.entitlements.active["Premium"]?.isActive == true
            
            if isActive {
                SubscriptionManager.shared.refresh() 
            }
            
            DispatchQueue.main.async {
                completion(isActive)
            }
        }
    }
    
    func notify(_ output: PaywallViewModelOutput) {
        delegate?.handleViewModelOutputs(output)
    }
}

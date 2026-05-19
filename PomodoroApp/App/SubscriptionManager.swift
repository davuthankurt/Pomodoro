//
//  SubscriptionManager.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 15.05.2026.
//

import Foundation
import RevenueCat

final class SubscriptionManager: NSObject, PurchasesDelegate {
    
    static let shared = SubscriptionManager()
    
    private(set) var isPremium: Bool = false
    
    private override init() {
        super.init()
        Purchases.shared.delegate = self
        fetchInitialStatus()
    }
    
    private func fetchInitialStatus() {
        Purchases.shared.getCustomerInfo { [weak self] customerInfo, error in
            guard let self else { return }
            self.updateStatus(customerInfo)
        }
    }
    
    func purchases(_ purchases: Purchases, receivedUpdated customerInfo: CustomerInfo) {
        updateStatus(customerInfo)
    }
    
    private func updateStatus(_ customerInfo: CustomerInfo?) {
        let isActive = customerInfo?.entitlements.active["Premium"]?.isActive == true ||
                       customerInfo?.entitlements.all["Premium"]?.isActive == true
        
        if isActive != self.isPremium {
            self.isPremium = isActive
            print("🔄 Premium durumu güncellendi → \(isActive)")
            
            NotificationCenter.default.post(name: .subscriptionStatusChanged, object: nil)
        }
    }
    
    func refresh() {
        fetchInitialStatus()
    }
}

extension Notification.Name {
    static let subscriptionStatusChanged = Notification.Name("subscriptionStatusChanged")
}

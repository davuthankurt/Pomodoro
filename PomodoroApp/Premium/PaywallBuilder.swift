//
//  PaywallBuilder.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 8.04.2026.
//
import UIKit

final class PaywallBuilder {
    static func make() -> PaywallViewController {
        let vc = PaywallViewController()
        vc.viewModel = PaywallViewModel()
        
        return vc
    }
}

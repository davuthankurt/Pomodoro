//
//  PetStoreBuilder.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 15.01.2026.
//

import UIKit

final class PetStoreBuilder {
    static func make() -> PetStoreViewController {
        let vc = PetStoreViewController()
        vc.viewModel = PetStoreViewModel()
        return vc
    }
}

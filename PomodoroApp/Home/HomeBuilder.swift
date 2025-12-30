//
//  HomeBuilder.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 15.11.2025.
//

import UIKit

final class HomeBuilder {
    static func make() -> HomeViewController {
        let vc = HomeViewController()
        vc.viewModel = HomeViewModel(context: app.router.context)
        return vc
    }
}

//
//  AppRouter.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 15.11.2025.
//

import UIKit


final class AppRouter {
    public let context = (UIApplication.shared.delegate as! AppDelegate).persistentContainer.viewContext
    
    func start(window: UIWindow) {
        
        let navigationController = UINavigationController(rootViewController: HomeBuilder.make())
        configureNavigationAppearence(navigationBar: navigationController.navigationBar)
        
        window.rootViewController = navigationController
        window.makeKeyAndVisible()
    }
    
    func configureNavigationAppearence(navigationBar: UINavigationBar) {
        let appearance = UINavigationBarAppearance()
        
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = .myDark
        appearance.titleTextAttributes = [.foregroundColor: UIColor.myBlue]
        appearance.backButtonAppearance.normal.titleTextAttributes = [.foregroundColor: UIColor.clear]
        
        navigationBar.standardAppearance = appearance
        navigationBar.scrollEdgeAppearance = appearance
        navigationBar.tintColor = .myBlue
    }
}

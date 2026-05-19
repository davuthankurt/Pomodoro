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
        
        if !UserDefaults.standard.bool(forKey: "HasOnboardCompleted") {
            let onboardVC = OnboardParentViewController(transitionStyle: .scroll, navigationOrientation: .horizontal, options: nil)
            window.rootViewController = onboardVC
        } else {
            let tabBarController = createTabBarController()
            window.rootViewController = tabBarController
        }
        window.makeKeyAndVisible()
    }
    
    func configureNavigationAppearence(navigationBar: UINavigationBar) {
        let appearance = UINavigationBarAppearance()
        
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = .myDark2
        appearance.titleTextAttributes = [.foregroundColor: UIColor.myBlue]
        appearance.backButtonAppearance.normal.titleTextAttributes = [.foregroundColor: UIColor.clear]
        
        navigationBar.standardAppearance = appearance
        navigationBar.scrollEdgeAppearance = appearance
        navigationBar.tintColor = .myBlue
    }
    
    private func createTabBarController() -> UITabBarController {
        let tabBarController = UITabBarController()
        configureTabBarAppearance(for: tabBarController.tabBar)
        
        let homeNavigationController = createNavigationController(
            rootViewController: HomeBuilder.make(),
            title: "Pet Pomodoro",
            image: UIImage(systemName: "clock")
        )
        
        let storeNavContr = createNavigationController(
            rootViewController: PetStoreBuilder.make(),
            title: "Catalog",
            image: UIImage(systemName: "pawprint")
        )
        
        let settingsNavCont = createNavigationController(
            rootViewController: SettingsBuilder.make(),
            title: "Settings",
            image: UIImage(systemName: "gearshape")
        )
        
        tabBarController.viewControllers = [
            homeNavigationController,
            storeNavContr,
            settingsNavCont
        ]
        
        return tabBarController
    }
    
    private func configureTabBarAppearance(for tabBar: UITabBar) {
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = .myLightDark3
        
        tabBar.standardAppearance = appearance
        tabBar.scrollEdgeAppearance = appearance
        tabBar.tintColor = .myBlue
        tabBar.unselectedItemTintColor = .myBlue.withAlphaComponent(0.5)
    }
    
    private func createNavigationController( rootViewController: UIViewController, title: String, image: UIImage?) -> UINavigationController {
        let navigationController = UINavigationController(rootViewController: rootViewController)
        navigationController.tabBarItem = UITabBarItem(title: title, image: image, tag: 0)
        
        configureNavigationAppearence(navigationBar: navigationController.navigationBar)
        return navigationController
    }
        
}

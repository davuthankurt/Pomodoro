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
        
//        let navigationController = UINavigationController(rootViewController: HomeBuilder.make())
//        configureNavigationAppearence(navigationBar: navigationController.navigationBar)
//        
//        window.rootViewController = navigationController
        let tabBarController = createTabBarController()
        window.rootViewController = tabBarController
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
    
//    func start(window: UIWindow){
//        if !UserDefaults.standard.bool(forKey: "hasAcceptedTermsAndPrivacy") {
//            window.rootViewController = PrivacyBuilder.make()
//        } else {
//            let tabBarController = createTabBarController()
//            window.rootViewController = tabBarController
//        }
//        window.makeKeyAndVisible()
//    }
    
    private func createTabBarController() -> UITabBarController {
        let tabBarController = UITabBarController()
        configureTabBarAppearance(for: tabBarController.tabBar)
        
        let homeNavigationController = createNavigationController(
            rootViewController: HomeBuilder.make(),
            title: "Home",
            image: UIImage(systemName: "clock")
        )
        
        let storeNavContr = createNavigationController(
            rootViewController: PetStoreBuilder.make(),
            title: "Store",
            image: UIImage(systemName: "pawprint")
        )
        
        tabBarController.viewControllers = [
            homeNavigationController,
            storeNavContr
        ]
        
        return tabBarController
    }
    
    private func configureTabBarAppearance(for tabBar: UITabBar) {
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = .myLightDark
        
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
        
//    func configureStatusBar(windowScene: UIWindowScene) -> UIView{
//        let statusBarFrame = windowScene.statusBarManager?.statusBarFrame ?? CGRect.zero
//        let statusBarView = UIView(frame: statusBarFrame)
//        statusBarView.backgroundColor = UIColor(red: 226/255, green: 241/255, blue: 231/255, alpha: 1)
//        return statusBarView
//    }
}

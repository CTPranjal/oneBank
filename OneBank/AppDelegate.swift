//
//  AppDelegate.swift
//  OneBank
//
//  Created by Gayuru Gunawardana on 28/11/19.
//  Copyright © 2019 iSwift. All rights reserved.
//

import UIKit
import CleverTapSDK

@UIApplicationMain
class AppDelegate: UIResponder, UIApplicationDelegate {

    var window: UIWindow? // For iOS 12 and earlier

    // iOS 12 and earlier entry point
    func application(_ application: UIApplication,
                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {

        // CleverTap setup
        CleverTap.autoIntegrate()
        CleverTap.setDebugLevel(CleverTapLogLevel.debug.rawValue)

        if #available(iOS 13.0, *) {
            // iOS 13+ uses the scene lifecycle below to set the window/root VC
        } else {
            // iOS 12 and earlier: set the root view controller here
            let window = UIWindow(frame: UIScreen.main.bounds)
                let isLoggedIn = UserDefaults.standard.bool(forKey: "isLoggedIn")

                if isLoggedIn {
                    // SKIP MAIN + LOGIN → GO STRAIGHT TO DASHBOARD
                    let dashboard = UIStoryboard(name: "Dashboard", bundle: nil)
                    window.rootViewController = dashboard.instantiateInitialViewController()
                } else {
                    // SHOW MAIN (welcome screen)
                    let main = UIStoryboard(name: "Main", bundle: nil)
                    window.rootViewController = main.instantiateInitialViewController()
                }

                self.window = window
                window.makeKeyAndVisible()
        }

        return true
    }

    // MARK: UISceneSession Lifecycle (iOS 13+)

    func application(_ application: UIApplication,
                     configurationForConnecting connectingSceneSession: UISceneSession,
                     options: UIScene.ConnectionOptions) -> UISceneConfiguration {

        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }

    func application(_ application: UIApplication,
                     didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
        // No-op
    }
}

// Make AppDelegate the UIWindowSceneDelegate to control the window on iOS 13+ without creating new files
@available(iOS 13.0, *)
extension AppDelegate: UIWindowSceneDelegate {

    func scene(_ scene: UIScene,
               willConnectTo session: UISceneSession,
               options connectionOptions: UIScene.ConnectionOptions) {

        guard let windowScene = (scene as? UIWindowScene) else { return }

        let window = UIWindow(windowScene: windowScene)
        let isLoggedIn = UserDefaults.standard.bool(forKey: "isLoggedIn")

        if isLoggedIn {
            let dashboardStoryboard = UIStoryboard(name: "Dashboard", bundle: nil)
            window.rootViewController = dashboardStoryboard.instantiateInitialViewController()
        } else {
            let mainStoryboard = UIStoryboard(name: "Main", bundle: nil)
            window.rootViewController = mainStoryboard.instantiateInitialViewController()
        }

        self.window = window
        window.makeKeyAndVisible()
    }
}

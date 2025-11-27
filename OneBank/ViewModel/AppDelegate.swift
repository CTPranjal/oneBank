import UIKit

@main
class AppDelegate: UIResponder, UIApplicationDelegate {

    var window: UIWindow? // Needed for iOS 12 and earlier

    // iOS 12 and earlier entry point
    func application(_ application: UIApplication,
                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {

        // If your project uses SceneDelegate (iOS 13+), this block runs only on iOS 12 and earlier.
        // On iOS 13+, SceneDelegate will set the window.
        if #available(iOS 13.0, *) {
            // Do nothing here; SceneDelegate will handle window setup
        } else {
            let window = UIWindow(frame: UIScreen.main.bounds)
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

        return true
    }

    // MARK: UISceneSession Lifecycle (iOS 13+)
    @available(iOS 13.0, *)
    func application(_ application: UIApplication,
                     configurationForConnecting connectingSceneSession: UISceneSession,
                     options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }

    @available(iOS 13.0, *)
    func application(_ application: UIApplication,
                     didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
        // No-op
    }
}

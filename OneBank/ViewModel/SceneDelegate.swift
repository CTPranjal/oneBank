// SceneDelegate.swift (snippet)
func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
    guard let windowScene = (scene as? UIWindowScene) else { return }

    let window = UIWindow(windowScene: windowScene)

    let isLoggedIn = UserDefaults.standard.bool(forKey: "isLoggedIn")
    if isLoggedIn {
        // Go straight to Dashboard storyboard initial VC
        let dashboardStoryboard = UIStoryboard(name: "Dashboard", bundle: nil)
        window.rootViewController = dashboardStoryboard.instantiateInitialViewController()
    } else {
        // Default launch (your Main storyboard initial VC)
        window.rootViewController = UIStoryboard(name: "Main", bundle: nil).instantiateInitialViewController()
    }

    self.window = window
    window.makeKeyAndVisible()
}

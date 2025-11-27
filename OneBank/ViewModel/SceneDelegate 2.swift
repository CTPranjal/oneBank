// SceneDelegate.swift (snippet)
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

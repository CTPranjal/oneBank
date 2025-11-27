//
//  LoginViewController.swift
//  OneBank
//
//  Created by Sogyal Thundup Sherpa on 30/11/19.
//  Copyright © 2019 iSwift. All rights reserved.
//

import UIKit
import CleverTapSDK

private enum LoginKeys {
    static let isLoggedIn = "isLoggedIn"
    static let loggedInUsername = "loggedInUsername"
}

class LoginViewController: UIViewController {
 
    @IBOutlet weak var passwordField: UITextField!
    @IBOutlet weak var usernameField: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        overrideUserInterfaceStyle = .light
        
        //Looks for single or multiple taps.
        let tap: UITapGestureRecognizer = UITapGestureRecognizer(target: self, action: Selector(("closeKeyboard")))
        view.addGestureRecognizer(tap)
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        // If already logged in, go straight to Dashboard storyboard
        let isLoggedIn = UserDefaults.standard.bool(forKey: LoginKeys.isLoggedIn)
        if isLoggedIn {
            if let savedUsername = UserDefaults.standard.string(forKey: LoginKeys.loggedInUsername) {
                usernameField.text = savedUsername
            }
            switchToDashboard()
        }
    }
    
    @objc func closeKeyboard() {
       view.endEditing(true)
    }

    @IBAction func loginAction(_ sender: Any) {
        let username = (usernameField.text ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
        // Optional: read password if you need it for your own auth flow (do NOT send to CleverTap)
        // let password = (passwordField.text ?? "")
        
        guard !username.isEmpty else {
            // You can show an alert/toast if needed
            return
        }
        
        // Save locally if your app uses this
        Globals.username = username
        
        // Build CleverTap profile for login. At minimum, set "Identity".
        let profile: [String: Any] = [
            "Identity": username
        ]
        
        // Send login to CleverTap
        CleverTap.sharedInstance()?.onUserLogin(profile)
        
        // Persist login state on device
        UserDefaults.standard.set(true, forKey: LoginKeys.isLoggedIn)
        UserDefaults.standard.set(username, forKey: LoginKeys.loggedInUsername)
        UserDefaults.standard.synchronize()
        
        // Go to Dashboard storyboard
        switchToDashboard()
    }
    
    private func switchToDashboard() {
        // Load the Dashboard.storyboard initial view controller
        let dashboardStoryboard = UIStoryboard(name: "Dashboard", bundle: nil)
        guard let dashboardRootVC = dashboardStoryboard.instantiateInitialViewController() else {
            assertionFailure("Dashboard.storyboard must have an Initial View Controller set.")
            return
        }
        
        if #available(iOS 13.0, *) {
            // SceneDelegate path
            if let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
               let sceneDelegate = scene.delegate as? NSObject,
               sceneDelegate.responds(to: Selector(("window"))) {
                
                let window = sceneDelegate.value(forKey: "window") as? UIWindow
                window?.rootViewController = dashboardRootVC
                window?.makeKeyAndVisible()
            } else {
                // Fallback
                UIApplication.shared.keyWindow?.rootViewController = dashboardRootVC
                UIApplication.shared.keyWindow?.makeKeyAndVisible()
            }
        } else {
            // iOS 12 and earlier
            UIApplication.shared.keyWindow?.rootViewController = dashboardRootVC
            UIApplication.shared.keyWindow?.makeKeyAndVisible()
        }
    }
    
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}

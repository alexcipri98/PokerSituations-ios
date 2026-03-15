//
//  PokerSituationsApp.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 6/2/26.
//

import SwiftUI
import Foundation
import FirebaseCore
import UserNotifications

@main
struct PokerSituationsApp: App {
    @ObservedObject private var userProfileManager = UserProfileManager.shared
    @State private var mustUpdate = false
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    
    init() {
        FirebaseApp.configure()
    }
    
    var body: some Scene {
        WindowGroup {
            Group {
                if userProfileManager.profile.hasCompletedOnboarding {
                    MainSectionContainerView()
                } else {
                    OnboardingView()
                }
            }
            .onAppear {
                VersionChecker.shared.checkVersion { state in
                    DispatchQueue.main.async {
                        if state == .forceUpdate {
                            mustUpdate = true
                        }
                    }
                }

                requestNotificationPermissionIfNeeded()
            }
            .fullScreenCover(isPresented: $mustUpdate) {
                ForceUpdateView()
            }
        }
        .environmentObject(userProfileManager)
    }

    func requestNotificationPermissionIfNeeded() {
        UNUserNotificationCenter.current().getNotificationSettings { settings in
            switch settings.authorizationStatus {
            case .notDetermined:
                UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound]) { granted, error in
                    if granted {
                        DispatchQueue.main.async {
                            handleAppOpen()
                        }
                    }
                }
            case .authorized, .provisional:
                DispatchQueue.main.async {
                    handleAppOpen()
                }
            default:
                break
            }
        }
    }

    func handleAppOpen() {
        cancelReactivationNotification()
        scheduleReactivationIn3Days()
        scheduleDailyTipIfNeeded()
        updateLastOpenDate()
    }

    func cancelReactivationNotification() {
        UNUserNotificationCenter.current()
            .removePendingNotificationRequests(withIdentifiers: ["reactivation"])
    }

    func scheduleReactivationIn3Days() {
        let content = UNMutableNotificationContent()
        content.title = "🃏 Ready to improve?"
        content.body = "Come back and test your poker skills."
        content.sound = .default

        let trigger = UNTimeIntervalNotificationTrigger(
            timeInterval: 3 * 24 * 60 * 60,
            repeats: false
        )

        let request = UNNotificationRequest(
            identifier: "reactivation",
            content: content,
            trigger: trigger
        )

        UNUserNotificationCenter.current().add(request)
    }

    func updateLastOpenDate() {
        UserDefaults.standard.set(Date(), forKey: "lastOpenDate")
    }

    func scheduleDailyTipIfNeeded() {
        UNUserNotificationCenter.current().getPendingNotificationRequests { requests in
            let exists = requests.contains { $0.identifier == "daily_tip" }

            if !exists {
                scheduleDailyTip()
            }
        }
    }

    func scheduleDailyTip() {
        let content = UNMutableNotificationContent()
        content.title = "🧠 Daily Poker Tip"
        content.body = "Open the app to improve your game today."
        content.sound = .default

        var dateComponents = DateComponents()
        dateComponents.hour = 20
        dateComponents.minute = 45

        let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)

        let request = UNNotificationRequest(
            identifier: "daily_tip",
            content: content,
            trigger: trigger
        )

        UNUserNotificationCenter.current().add(request)
    }
}

final class AppDelegate: NSObject, UIApplicationDelegate, UNUserNotificationCenterDelegate {

    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil
    ) -> Bool {
        UNUserNotificationCenter.current().delegate = self
        return true
    }

    func userNotificationCenter(
        _ center: UNUserNotificationCenter,
        didReceive response: UNNotificationResponse,
        withCompletionHandler completionHandler: @escaping () -> Void
    ) {
        let identifier = response.notification.request.identifier

        if identifier == "daily_tip" || identifier == "reactivation" {
            DispatchQueue.main.async {
                NavigationRouter.shared.shouldOpenLearn = true
            }
        }

        completionHandler()
    }
}

//
//  SettingsViewModel.swift
//  PokerSituations
//

import Foundation
import Combine
import UserNotifications

final class SettingsViewModel: ObservableObject {
    
    @Published var isDailyReminderEnabled: Bool
    @Published var isInactivityReminderEnabled: Bool
    
    private let store: NotificationPreferencesStore
    
    // MARK: - App Info
    
    var appVersion: String {
        Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0.0"
    }
    
    var buildNumber: String {
        Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "1"
    }
    
    // MARK: - Init
    
    init(store: NotificationPreferencesStore = NotificationPreferencesStore()) {
        self.store = store
        self.isDailyReminderEnabled = store.isDailyReminderEnabled
        self.isInactivityReminderEnabled = store.isInactivityReminderEnabled
    }
    
    // MARK: - Notification Toggles
    
    func toggleDailyReminder(_ enabled: Bool) {
        isDailyReminderEnabled = enabled
        store.isDailyReminderEnabled = enabled
        if enabled {
            requestPermissionIfNeeded { granted in
                if granted {
                    self.scheduleDailyReminder()
                }
            }
        } else {
            cancelNotification(identifier: "daily_reminder")
        }
    }
    
    func toggleInactivityReminder(_ enabled: Bool) {
        isInactivityReminderEnabled = enabled
        store.isInactivityReminderEnabled = enabled
        if enabled {
            requestPermissionIfNeeded { granted in
                if granted {
                    self.scheduleInactivityReminder()
                }
            }
        } else {
            cancelNotification(identifier: "inactivity_reminder")
        }
    }
    
    // MARK: - Private: Notifications
    
    private func requestPermissionIfNeeded(completion: @escaping (Bool) -> Void) {
        UNUserNotificationCenter.current().getNotificationSettings { settings in
            DispatchQueue.main.async {
                switch settings.authorizationStatus {
                case .authorized, .provisional, .ephemeral:
                    completion(true)
                case .notDetermined:
                    UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) { granted, _ in
                        DispatchQueue.main.async { completion(granted) }
                    }
                default:
                    completion(false)
                }
            }
        }
    }
    
    private func scheduleDailyReminder() {
        let content = UNMutableNotificationContent()
        content.title = "Poker Situations"
        content.body = "¡Tu consejo diario de poker te espera! 🃏"
        content.sound = .default
        
        var dateComponents = DateComponents()
        dateComponents.hour = 10
        dateComponents.minute = 0
        
        let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
        let request = UNNotificationRequest(identifier: "daily_reminder", content: content, trigger: trigger)
        UNUserNotificationCenter.current().add(request)
    }
    
    private func scheduleInactivityReminder() {
        let content = UNMutableNotificationContent()
        content.title = "Poker Situations"
        content.body = "Han pasado 3 días sin practicar. ¡Mantén el ritmo! 🎯"
        content.sound = .default
        
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 3 * 24 * 60 * 60, repeats: false)
        let request = UNNotificationRequest(identifier: "inactivity_reminder", content: content, trigger: trigger)
        UNUserNotificationCenter.current().add(request)
    }
    
    private func cancelNotification(identifier: String) {
        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: [identifier])
    }
}

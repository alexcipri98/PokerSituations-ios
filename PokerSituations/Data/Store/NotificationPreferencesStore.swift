//
//  NotificationPreferencesStore.swift
//  PokerSituations
//

import Foundation

final class NotificationPreferencesStore {
    
    private enum Keys {
        static let dailyReminder = "notif.dailyReminder"
        static let inactivityReminder = "notif.inactivityReminder"
        static let hasRequestedReview = "notif.hasRequestedReview"
    }
    
    var isDailyReminderEnabled: Bool {
        get { UserDefaults.standard.bool(forKey: Keys.dailyReminder) }
        set { UserDefaults.standard.set(newValue, forKey: Keys.dailyReminder) }
    }
    
    var isInactivityReminderEnabled: Bool {
        get { UserDefaults.standard.bool(forKey: Keys.inactivityReminder) }
        set { UserDefaults.standard.set(newValue, forKey: Keys.inactivityReminder) }
    }
    
    var hasRequestedReview: Bool {
        get { UserDefaults.standard.bool(forKey: Keys.hasRequestedReview) }
        set { UserDefaults.standard.set(newValue, forKey: Keys.hasRequestedReview) }
    }
}

//
//  PokerSituationsApp.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 6/2/26.
//

import SwiftUI
import Foundation

@main
struct PokerSituationsApp: App {
    @ObservedObject private var userProfileManager = UserProfileManager.shared
    
    var body: some Scene {
        WindowGroup {
            if userProfileManager.profile.hasCompletedOnboarding {
                SituationView()
            } else {
                OnboardingView()
            }
        }
        .environmentObject(userProfileManager)
    }
}

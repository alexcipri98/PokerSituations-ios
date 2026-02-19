//
//  PokerSituationsApp.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 6/2/26.
//

import SwiftUI
import Foundation
import FirebaseCore

@main
struct PokerSituationsApp: App {
    @ObservedObject private var userProfileManager = UserProfileManager.shared
    @State private var mustUpdate = false
    
    init() {
        FirebaseApp.configure()
    }
    
    var body: some Scene {
        WindowGroup {
            Group {
                if userProfileManager.profile.hasCompletedOnboarding {
                    SituationView()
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
            }
            .fullScreenCover(isPresented: $mustUpdate) {
                ForceUpdateView()
            }
        }
        .environmentObject(userProfileManager)
    }
}

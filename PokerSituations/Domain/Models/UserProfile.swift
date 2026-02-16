//
//  UserProfile.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 13/2/26.
//

import Foundation
import SwiftUI
import Combine

// MARK: - UserProfile Model

struct UserProfile: Codable, Equatable {
    var experienceYears: String?
    var weeklyBudget: String?
    var playingStyle: String?
    var preferredGameType: String?
    var hasCompletedOnboarding: Bool = false
}

// MARK: - UserProfileManager (Domain layer — delegates persistence to Data layer)

final class UserProfileManager: ObservableObject {
    
    static let shared = UserProfileManager()
    
    private let store: UserProfileStore
    
    @Published var profile: UserProfile {
        didSet { store.save(profile) }
    }
    
    private init(store: UserProfileStore = UserProfileStore()) {
        self.store = store
        self.profile = store.load() ?? UserProfile()
    }
    
    func completeOnboarding(
        experienceYears: String?,
        weeklyBudget: String?,
        playingStyle: String?,
        preferredGameType: String?
    ) {
        profile.experienceYears = experienceYears
        profile.weeklyBudget = weeklyBudget
        profile.playingStyle = playingStyle
        profile.preferredGameType = preferredGameType
        profile.hasCompletedOnboarding = true
    }
    
    func reset() {
        store.clear()
        profile = UserProfile()
    }
}

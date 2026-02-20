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
    var experience: String?
    var gameFormat: String?
    var weeklyBudget: String?
    var playingStyle: String?
    var frustration: String?
    var handReview: String?
    var ambition: String?
    var trainingPreference: String?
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
    
    func completeOnboarding(answers: [Int: String]) {
        profile.experience = answers[0]
        profile.gameFormat = answers[1]
        profile.weeklyBudget = answers[2]
        profile.playingStyle = answers[3]
        profile.frustration = answers[4]
        profile.handReview = answers[5]
        profile.ambition = answers[6]
        profile.trainingPreference = answers[7]
        profile.hasCompletedOnboarding = true
    }
    
    func reset() {
        store.clear()
        profile = UserProfile()
    }
}

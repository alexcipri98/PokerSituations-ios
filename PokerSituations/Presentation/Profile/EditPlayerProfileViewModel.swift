//
//  EditPlayerProfileViewModel.swift
//  PokerSituations
//

import Foundation
import Combine

// MARK: - ProfileField

enum ProfileField: Int, CaseIterable {
    case experience = 0
    case gameFormat = 1
    case weeklyBudget = 2
    case playingStyle = 3
    case frustration = 4
    case handReview = 5
    case ambition = 6
    case trainingPreference = 7
}

// MARK: - SaveResult

enum SaveResult: Equatable {
    case success
    case reset
    case error(String)
}

// MARK: - ViewModel

final class EditPlayerProfileViewModel: ObservableObject {
    
    @Published var draft: UserProfile
    @Published var isLoading = false
    @Published var saveResult: SaveResult? = nil
    @Published var error: String? = nil
    
    let originalProfile: UserProfile
    private let profileManager: UserProfileManager
    
    let questions: [OnboardingQuestion] = [
        OnboardingQuestion(
            id: 0,
            icon: "clock.fill",
            category: L10n.onboardingQ1Category,
            question: L10n.onboardingQ1Question,
            options: [
                L10n.onboardingQ1Opt1,
                L10n.onboardingQ1Opt2,
                L10n.onboardingQ1Opt3,
                L10n.onboardingQ1Opt4
            ]
        ),
        OnboardingQuestion(
            id: 1,
            icon: "suit.spade.fill",
            category: L10n.onboardingQ2Category,
            question: L10n.onboardingQ2Question,
            options: [
                L10n.onboardingQ2Opt1,
                L10n.onboardingQ2Opt2,
                L10n.onboardingQ2Opt3,
                L10n.onboardingQ2Opt4,
                L10n.onboardingQ2Opt5
            ]
        ),
        OnboardingQuestion(
            id: 2,
            icon: "dollarsign.circle.fill",
            category: L10n.onboardingQ3Category,
            question: L10n.onboardingQ3Question,
            options: [
                L10n.onboardingQ3Opt1,
                L10n.onboardingQ3Opt2,
                L10n.onboardingQ3Opt3,
                L10n.onboardingQ3Opt4,
                L10n.onboardingQ3Opt5
            ]
        ),
        OnboardingQuestion(
            id: 3,
            icon: "flame.fill",
            category: L10n.onboardingQ4Category,
            question: L10n.onboardingQ4Question,
            options: [
                L10n.onboardingQ4Opt1,
                L10n.onboardingQ4Opt2,
                L10n.onboardingQ4Opt3,
                L10n.onboardingQ4Opt4,
                L10n.onboardingQ4Opt5
            ]
        ),
        OnboardingQuestion(
            id: 4,
            icon: "bolt.heart.fill",
            category: L10n.onboardingQ5Category,
            question: L10n.onboardingQ5Question,
            options: [
                L10n.onboardingQ5Opt1,
                L10n.onboardingQ5Opt2,
                L10n.onboardingQ5Opt3,
                L10n.onboardingQ5Opt4,
                L10n.onboardingQ5Opt5
            ]
        ),
        OnboardingQuestion(
            id: 5,
            icon: "book.fill",
            category: L10n.onboardingQ6Category,
            question: L10n.onboardingQ6Question,
            options: [
                L10n.onboardingQ6Opt1,
                L10n.onboardingQ6Opt2,
                L10n.onboardingQ6Opt3,
                L10n.onboardingQ6Opt4
            ]
        ),
        OnboardingQuestion(
            id: 6,
            icon: "trophy.fill",
            category: L10n.onboardingQ7Category,
            question: L10n.onboardingQ7Question,
            options: [
                L10n.onboardingQ7Opt1,
                L10n.onboardingQ7Opt2,
                L10n.onboardingQ7Opt3,
                L10n.onboardingQ7Opt4,
                L10n.onboardingQ7Opt5
            ]
        ),
        OnboardingQuestion(
            id: 7,
            icon: "target",
            category: L10n.onboardingQ8Category,
            question: L10n.onboardingQ8Question,
            options: [
                L10n.onboardingQ8Opt1,
                L10n.onboardingQ8Opt2,
                L10n.onboardingQ8Opt3,
                L10n.onboardingQ8Opt4
            ]
        )
    ]
    
    // MARK: - Init
    
    init(profileManager: UserProfileManager = .shared) {
        self.profileManager = profileManager
        let current = profileManager.profile
        self.originalProfile = current
        self.draft = current
    }
    
    // MARK: - Computed
    
    var hasUnsavedChanges: Bool {
        draft != originalProfile
    }
    
    // MARK: - Field Access
    
    func selectedValue(for field: ProfileField) -> String? {
        switch field {
        case .experience:        return draft.experience
        case .gameFormat:         return draft.gameFormat
        case .weeklyBudget:      return draft.weeklyBudget
        case .playingStyle:      return draft.playingStyle
        case .frustration:       return draft.frustration
        case .handReview:        return draft.handReview
        case .ambition:          return draft.ambition
        case .trainingPreference: return draft.trainingPreference
        }
    }
    
    func updateField(_ field: ProfileField, value: String) {
        switch field {
        case .experience:        draft.experience = value
        case .gameFormat:         draft.gameFormat = value
        case .weeklyBudget:      draft.weeklyBudget = value
        case .playingStyle:      draft.playingStyle = value
        case .frustration:       draft.frustration = value
        case .handReview:        draft.handReview = value
        case .ambition:          draft.ambition = value
        case .trainingPreference: draft.trainingPreference = value
        }
    }
    
    func question(for field: ProfileField) -> OnboardingQuestion {
        questions[field.rawValue]
    }
    
    // MARK: - Save
    
    func saveProfile() {
        isLoading = true
        draft.hasCompletedOnboarding = true
        profileManager.profile = draft
        isLoading = false
        saveResult = .success
    }
    
    func resetProfile() {
        profileManager.reset()
        saveResult = .reset
    }
}

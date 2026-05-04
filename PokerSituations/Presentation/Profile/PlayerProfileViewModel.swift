//
//  PlayerProfileViewModel.swift
//  PokerSituations
//

import Foundation
import Combine

final class PlayerProfileViewModel: ObservableObject {
    
    // MARK: - UI State
    
    enum UIState: Equatable {
        case loading
        case empty
        case content(UserProfile)
        case error(String)
    }
    
    @Published var state: UIState = .loading
    
    private let profileManager: UserProfileManager
    private var cancellables = Set<AnyCancellable>()
    
    // MARK: - Init
    
    init(profileManager: UserProfileManager = .shared) {
        self.profileManager = profileManager
        
        profileManager.$profile
            .receive(on: DispatchQueue.main)
            .sink { [weak self] profile in
                self?.handleProfile(profile)
            }
            .store(in: &cancellables)
    }
    
    // MARK: - Public
    
    func refreshProfile() {
        let profile = profileManager.profile
        handleProfile(profile)
    }
    
    func clearError() {
        if case .error = state {
            state = .loading
            refreshProfile()
        }
    }
    
    // MARK: - Private
    
    private func handleProfile(_ profile: UserProfile) {
        if profile.hasCompletedOnboarding {
            state = .content(profile)
        } else {
            state = .empty
        }
    }
}

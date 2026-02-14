//
//  UserProfileStore.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 13/2/26.
//

import Foundation

final class UserProfileStore {
    
    private let key = "userProfile"
    
    func load() -> UserProfile? {
        guard
            let data = UserDefaults.standard.data(forKey: key),
            let profile = try? JSONDecoder().decode(UserProfile.self, from: data)
        else {
            return nil
        }
        return profile
    }
    
    func save(_ profile: UserProfile) {
        let data = try? JSONEncoder().encode(profile)
        UserDefaults.standard.set(data, forKey: key)
    }
    
    func clear() {
        UserDefaults.standard.removeObject(forKey: key)
    }
}

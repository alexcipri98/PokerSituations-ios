//
//  CacheTimestampStore.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 23/2/26.
//

import Foundation

final class CacheTimestampStore {
    
    private let userDefaults = UserDefaults.standard
    private let threeDaysInSeconds: TimeInterval = 3 * 24 * 60 * 60
    
    enum CacheType: String {
        case versionCheck = "lastVersionCheckTimestamp"
        case situationsFetch = "lastSituationsFetchTimestamp"
    }
    
    func shouldFetch(for type: CacheType) -> Bool {
        guard let lastFetch = userDefaults.object(forKey: type.rawValue) as? Date else {
            return true
        }
        
        let timeSinceLastFetch = Date().timeIntervalSince(lastFetch)
        return timeSinceLastFetch >= threeDaysInSeconds
    }
    
    func markFetched(for type: CacheType) {
        userDefaults.set(Date(), forKey: type.rawValue)
    }
}

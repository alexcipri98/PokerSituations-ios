//
//  VersionCheckerRepository.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 19/2/26.
//

import Foundation
import FirebaseRemoteConfig

final class VersionChecker {

    static let shared = VersionChecker()
    
    private let remoteConfig = RemoteConfig.remoteConfig()
    private let timestampStore = CacheTimestampStore()
    
    private init() {
        let settings = RemoteConfigSettings()
        settings.minimumFetchInterval = 43200 // 12 horas
        remoteConfig.configSettings = settings
        
        // Valores por defecto por si falla Remote Config
        remoteConfig.setDefaults([
            "minimumiOSSupportedVersion": "1.0.0" as NSObject
        ])
    }
    
    enum UpdateState {
        case upToDate
        case forceUpdate
    }
    
    func checkVersion(completion: @escaping (UpdateState) -> Void) {
        
        guard timestampStore.shouldFetch(for: .versionCheck) else {
            completion(.upToDate)
            return
        }
        
        remoteConfig.fetchAndActivate { status, error in
            
            guard error == nil else {
                completion(.upToDate)
                return
            }
            
            self.timestampStore.markFetched(for: .versionCheck)
            
            let minimumVersion = self.remoteConfig
                .configValue(forKey: "minimumiOSSupportedVersion")
                .stringValue
            
            let currentVersion = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String

            if let currentVersion = currentVersion,
               currentVersion.compare(minimumVersion, options: .numeric) == .orderedAscending {
                completion(.forceUpdate)
            } else {
                completion(.upToDate)
            }
        }
    }
}

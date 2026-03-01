//
//  LocalSituationRepository.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 6/2/26.
//

import Foundation

final class LocalSituationRepository: SituationRepository {

    private let cacheURL: URL = {
        FileManager.default
            .urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("situations_cache.json")
    }()
    
    private let timestampStore = CacheTimestampStore()

    // To get from the local json, only in development, not in production
    func loadFromBundle() -> [PokerSituation] {
        guard
            let url = Bundle.main.url(forResource: "Situations", withExtension: "json"),
            let data = try? Data(contentsOf: url),
            let situations = try? JSONDecoder().decode([PokerSituation].self, from: data)
        else {
            return []
        }
        return situations
    }

    func loadAll() -> [PokerSituation] {
        // 1️⃣ Cache
        if let data = try? Data(contentsOf: cacheURL),
           let situations = try? JSONDecoder().decode([PokerSituation].self, from: data) {
            return situations
        }

        // 2️⃣ Bundle (opcional, solo dev)
        if let url = Bundle.main.url(forResource: "situations", withExtension: "json"),
           let data = try? Data(contentsOf: url),
           let situations = try? JSONDecoder().decode([PokerSituation].self, from: data) {
            return situations
        }

        // 3️⃣ Nada todavía → normal
        return []
    }

    func save(_ situations: [PokerSituation]) {
        if let data = try? JSONEncoder().encode(situations) {
            try? data.write(to: cacheURL)
        }
    }
    
    func shouldFetchRemote() -> Bool {
        timestampStore.shouldFetch(for: .situationsFetch)
    }
    
    func markRemoteFetched() {
        timestampStore.markFetched(for: .situationsFetch)
    }
}

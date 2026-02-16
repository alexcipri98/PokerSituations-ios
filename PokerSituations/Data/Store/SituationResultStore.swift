//
//  SituationResultStore.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 13/2/26.
//

import Foundation

final class SituationResultStore {
    
    private let key = "situation_results"
    
    func loadAll() -> [SituationResult] {
        guard
            let data = UserDefaults.standard.data(forKey: key),
            let results = try? JSONDecoder().decode([SituationResult].self, from: data)
        else {
            return []
        }
        return results
    }
    
    func save(_ results: [SituationResult]) {
        let data = try? JSONEncoder().encode(results)
        UserDefaults.standard.set(data, forKey: key)
    }
    
    func append(_ result: SituationResult) {
        var results = loadAll()
        results.removeAll { $0.situationID == result.situationID }
        results.append(result)
        save(results)
    }
    
    func clear() {
        UserDefaults.standard.removeObject(forKey: key)
    }
}

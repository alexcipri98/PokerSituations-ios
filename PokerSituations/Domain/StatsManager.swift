//
//  StatsManager.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 13/2/26.
//

import Foundation

final class StatsManager {
    
    static let shared = StatsManager()
    
    private let store: SituationResultStore
    
    private init(store: SituationResultStore = SituationResultStore()) {
        self.store = store
    }
    
    // MARK: - Record
    
    func record(situation: PokerSituation, selectedAction: ActionType, isCorrect: Bool) {
        let result = SituationResult(
            situation: situation,
            selectedAction: selectedAction,
            isCorrect: isCorrect
        )
        store.append(result)
    }
    
    // MARK: - Query
    
    func allResults() -> [SituationResult] {
        store.loadAll()
    }
    
    // MARK: - Stats by Position
    
    func statsByPosition() -> [Position: PositionStat] {
        let results = store.loadAll()
        var grouped: [Position: [SituationResult]] = [:]
        
        for result in results {
            grouped[result.heroPosition, default: []].append(result)
        }
        
        return grouped.mapValues { PositionStat(results: $0) }
    }
    
    func stat(for position: Position) -> PositionStat {
        let results = store.loadAll().filter { $0.heroPosition == position }
        return PositionStat(results: results)
    }
    
    func results(for position: Position) -> [SituationResult] {
        store.loadAll()
            .filter { $0.heroPosition == position }
            .sorted { $0.date > $1.date }
    }
    
    // MARK: - Stats by Game Type
    
    func statsByGameType() -> [GameType: PositionStat] {
        let results = store.loadAll()
        var grouped: [GameType: [SituationResult]] = [:]
        
        for result in results {
            grouped[result.gameType, default: []].append(result)
        }
        
        return grouped.mapValues { PositionStat(results: $0) }
    }
    
    // MARK: - Stats by Difficulty
    
    func statsByDifficulty() -> [Difficulty: PositionStat] {
        let results = store.loadAll()
        var grouped: [Difficulty: [SituationResult]] = [:]
        
        for result in results {
            grouped[result.difficulty, default: []].append(result)
        }
        
        return grouped.mapValues { PositionStat(results: $0) }
    }
    
    // MARK: - Stats by Action Type
    
    func statsByCorrectAction() -> [ActionType: PositionStat] {
        let results = store.loadAll()
        var grouped: [ActionType: [SituationResult]] = [:]
        
        for result in results {
            grouped[result.correctAction, default: []].append(result)
        }
        
        return grouped.mapValues { PositionStat(results: $0) }
    }
    
    // MARK: - Global
    
    func globalStat() -> PositionStat {
        PositionStat(results: store.loadAll())
    }
    
    // MARK: - Failed Situations (not yet corrected)
    
    /// Returns the most recent failed result for each situation that hasn't been corrected since.
    /// A situation is "pending" if the last attempt was incorrect.
    func pendingMistakes() -> [SituationResult] {
        let results = store.loadAll()
        
        // Group by situationID, keep only the latest result per situation
        var latestBySituation: [String: SituationResult] = [:]
        for result in results {
            if let existing = latestBySituation[result.situationID] {
                if result.date > existing.date {
                    latestBySituation[result.situationID] = result
                }
            } else {
                latestBySituation[result.situationID] = result
            }
        }
        
        // Filter only those whose last attempt was incorrect
        return latestBySituation.values
            .filter { !$0.isCorrect }
            .sorted { $0.date > $1.date }
    }
    
    /// Number of times a situation has been failed
    func failCount(for situationID: String) -> Int {
        store.loadAll()
            .filter { $0.situationID == situationID && !$0.isCorrect }
            .count
    }
    
    // MARK: - Reset
    
    func reset() {
        store.clear()
    }
}

// MARK: - PositionStat (reusable stat summary)

struct PositionStat {
    let total: Int
    let correct: Int
    
    var incorrect: Int { total - correct }
    
    var accuracy: Double {
        guard total > 0 else { return 0 }
        return Double(correct) / Double(total)
    }
    
    var accuracyPercent: Int {
        Int((accuracy * 100).rounded())
    }
    
    init(results: [SituationResult]) {
        self.total = results.count
        self.correct = results.filter(\.isCorrect).count
    }
}

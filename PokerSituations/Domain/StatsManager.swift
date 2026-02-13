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

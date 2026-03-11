//
//  MistakesViewModel.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 13/2/26.
//

import Foundation
import Combine
import FirebaseAnalytics

enum MistakeSortOption {
    case date, position, difficulty
}

final class MistakesViewModel: ObservableObject {
    
    @Published var mistakes: [SituationResult] = []
    @Published var retrySituation: PokerSituation?
    @Published var filterPosition: Position? = nil
    @Published var sortOption: MistakeSortOption = .date
    @Published var sortAscending: Bool = false
    
    private var allMistakes: [SituationResult] = []
    private let statsManager = StatsManager.shared
    private let situationProvider = SituationProvider()
    private var isLoaded = false
    
    var availablePositions: [Position] {
        let positions = Set(allMistakes.map(\.heroPosition))
        return Position.allCases.filter { positions.contains($0) }
    }
    
    func refresh() {
        allMistakes = statsManager.pendingMistakes()
        applyFilterAndSort()
        
        if !isLoaded {
            situationProvider.load { [weak self] in
                self?.isLoaded = true
                self?.objectWillChange.send()
            }
        }
    }
    
    func toggleSort(_ option: MistakeSortOption) {
        if sortOption == option {
            sortAscending.toggle()
        } else {
            sortOption = option
            sortAscending = false
        }
        applyFilterAndSort()
    }
    
    func applyFilterAndSort() {
        var result = allMistakes
        
        if let pos = filterPosition {
            result = result.filter { $0.heroPosition == pos }
        }
        
        switch sortOption {
        case .date:
            result.sort { sortAscending ? $0.date < $1.date : $0.date > $1.date }
        case .position:
            result.sort { sortAscending ? $0.heroPosition.rawValue > $1.heroPosition.rawValue : $0.heroPosition.rawValue < $1.heroPosition.rawValue }
        case .difficulty:
            result.sort { sortAscending ? difficultyOrder($0.difficulty) < difficultyOrder($1.difficulty) : difficultyOrder($0.difficulty) > difficultyOrder($1.difficulty) }
        }
        
        mistakes = result
    }
    
    private func difficultyOrder(_ d: Difficulty) -> Int {
        switch d {
        case .hard: return 3
        case .medium: return 2
        case .easy: return 1
        }
    }
    
    func failCount(for situationID: String) -> Int {
        statsManager.failCount(for: situationID)
    }
    
    func heroCards(for situationID: String) -> [String] {
        situationProvider.find(byID: situationID)?.hero.holeCards ?? []
    }
    
    func retry(_ mistake: SituationResult) {
        if let situation = situationProvider.find(byID: mistake.situationID) {
            Analytics.logEvent("situationTappedToRetryInMistakesView", parameters: ["situationId":mistake.situationID])
            retrySituation = situation
        }
    }
}

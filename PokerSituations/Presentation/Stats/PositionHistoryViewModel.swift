//
//  PositionHistoryViewModel.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 16/2/26.
//

import Foundation
import Combine
import FirebaseAnalytics

enum HistorySortOption {
    case date, difficulty
}

final class PositionHistoryViewModel: ObservableObject {
    
    @Published var results: [SituationResult] = []
    @Published var retrySituation: PokerSituation?
    @Published var sortOption: HistorySortOption = .date
    @Published var sortAscending: Bool = false
    @Published var filterCorrect: Bool? = nil
    
    let position: Position
    
    private var allResults: [SituationResult] = []
    private let statsManager = StatsManager.shared
    private let situationProvider = SituationProvider()
    private var isLoaded = false
    
    init(position: Position) {
        self.position = position
    }
    
    func refresh() {
        allResults = statsManager.results(for: position)
        applyFilterAndSort()
        
        if !isLoaded {
            situationProvider.load { [weak self] in
                self?.isLoaded = true
                self?.objectWillChange.send()
            }
        }
    }
    
    func toggleSort(_ option: HistorySortOption) {
        if sortOption == option {
            sortAscending.toggle()
        } else {
            sortOption = option
            sortAscending = false
        }
        applyFilterAndSort()
    }
    
    func applyFilterAndSort() {
        var result = allResults
        
        if let correct = filterCorrect {
            result = result.filter { $0.isCorrect == correct }
        }
        
        switch sortOption {
        case .date:
            result.sort { sortAscending ? $0.date < $1.date : $0.date > $1.date }
        case .difficulty:
            result.sort { sortAscending ? difficultyOrder($0.difficulty) < difficultyOrder($1.difficulty) : difficultyOrder($0.difficulty) > difficultyOrder($1.difficulty) }
        }
        
        results = result
    }
    
    private func difficultyOrder(_ d: Difficulty) -> Int {
        switch d {
        case .hard: return 3
        case .medium: return 2
        case .easy: return 1
        }
    }
    
    func heroCards(for situationID: String) -> [String] {
        situationProvider.find(byID: situationID)?.hero.holeCards ?? []
    }
    
    func retry(_ result: SituationResult) {
        if let situation = situationProvider.find(byID: result.situationID) {
            Analytics.logEvent("situationTappedToRetryInPositionHistoryView", parameters: ["situationId": result.situationID])
            retrySituation = situation
        }
    }
}

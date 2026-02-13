//
//  MistakesViewModel.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 13/2/26.
//

import Foundation
import Combine

final class MistakesViewModel: ObservableObject {
    
    @Published var mistakes: [SituationResult] = []
    @Published var retrySituation: PokerSituation?
    
    private let statsManager = StatsManager.shared
    private let situationProvider = SituationProvider()
    private var isLoaded = false
    
    func refresh() {
        mistakes = statsManager.pendingMistakes()
        
        if !isLoaded {
            situationProvider.load { [weak self] in
                self?.isLoaded = true
            }
        }
    }
    
    func failCount(for situationID: String) -> Int {
        statsManager.failCount(for: situationID)
    }
    
    func retry(_ mistake: SituationResult) {
        if let situation = situationProvider.find(byID: mistake.situationID) {
            retrySituation = situation
        }
    }
}

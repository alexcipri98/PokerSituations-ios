//
//  PositionHistoryViewModel.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 16/2/26.
//

import Foundation
import Combine

final class PositionHistoryViewModel: ObservableObject {
    
    @Published var results: [SituationResult] = []
    @Published var retrySituation: PokerSituation?
    
    let position: Position
    
    private let statsManager = StatsManager.shared
    private let situationProvider = SituationProvider()
    private var isLoaded = false
    
    init(position: Position) {
        self.position = position
    }
    
    func refresh() {
        results = statsManager.results(for: position)
        
        if !isLoaded {
            situationProvider.load { [weak self] in
                self?.isLoaded = true
            }
        }
    }
    
    func retry(_ result: SituationResult) {
        if let situation = situationProvider.find(byID: result.situationID) {
            retrySituation = situation
        }
    }
}

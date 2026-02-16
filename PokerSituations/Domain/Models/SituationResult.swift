//
//  SituationResult.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 13/2/26.
//

import Foundation

struct SituationResult: Codable, Identifiable {
    let id: UUID
    let situationID: String
    let date: Date
    
    // Context from the situation
    let heroPosition: Position
    let gameType: GameType
    let difficulty: Difficulty
    let tableSize: Int
    let tags: [String]
    
    // What the user did
    let selectedAction: ActionType
    let correctAction: ActionType
    let isCorrect: Bool
    
    init(
        situation: PokerSituation,
        selectedAction: ActionType,
        isCorrect: Bool
    ) {
        self.id = UUID()
        self.situationID = situation.id
        self.date = Date()
        self.heroPosition = situation.hero.position
        self.gameType = situation.gameType
        self.difficulty = situation.difficulty
        self.tableSize = situation.tableSize
        self.tags = situation.tags ?? []
        self.selectedAction = selectedAction
        self.correctAction = situation.correctAction.type
        self.isCorrect = isCorrect
    }
}

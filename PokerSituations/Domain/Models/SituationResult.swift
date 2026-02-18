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
    let heroCards: [String]
    let gameType: GameType
    let difficulty: Difficulty
    let tableSize: Int
    let tags: [String]
    
    // What the user did
    let selectedAction: ActionType
    let correctAction: ActionType
    let isCorrect: Bool
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        id = try container.decode(UUID.self, forKey: .id)
        situationID = try container.decode(String.self, forKey: .situationID)
        date = try container.decode(Date.self, forKey: .date)
        heroPosition = try container.decode(Position.self, forKey: .heroPosition)
        heroCards = try container.decodeIfPresent([String].self, forKey: .heroCards) ?? []
        gameType = try container.decode(GameType.self, forKey: .gameType)
        difficulty = try container.decode(Difficulty.self, forKey: .difficulty)
        tableSize = try container.decode(Int.self, forKey: .tableSize)
        tags = try container.decode([String].self, forKey: .tags)
        selectedAction = try container.decode(ActionType.self, forKey: .selectedAction)
        correctAction = try container.decode(ActionType.self, forKey: .correctAction)
        isCorrect = try container.decode(Bool.self, forKey: .isCorrect)
    }
    
    init(
        situation: PokerSituation,
        selectedAction: ActionType,
        isCorrect: Bool
    ) {
        self.id = UUID()
        self.situationID = situation.id
        self.date = Date()
        self.heroPosition = situation.hero.position
        self.heroCards = situation.hero.holeCards
        self.gameType = situation.gameType
        self.difficulty = situation.difficulty
        self.tableSize = situation.tableSize
        self.tags = situation.tags ?? []
        self.selectedAction = selectedAction
        self.correctAction = situation.correctAction.type
        self.isCorrect = isCorrect
    }
}

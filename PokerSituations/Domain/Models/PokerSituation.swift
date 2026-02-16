//
//  PokerSituation.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 6/2/26.
//

import Foundation

struct PokerSituation: Codable, Identifiable {
    let id: String
    let gameType: GameType
    let tableSize: Int
    let blinds: Blinds
    let hero: Hero
    let players: [PlayerStack]?
    let pot: Pot
    let preflopAction: [PlayerAction]
    let heroTurn: Bool
    let availableActions: [AvailableAction]
    let correctAction: CorrectAction
    let explanation: Explanation
    let difficulty: Difficulty
    let tags: [String]?
}

extension PokerSituation {
    func stack(for position: Position) -> Double? {

        // 1️⃣ Si hay players, úsalo
        if let players {
            return players.first(where: { $0.position == position })?.stackBB
        }

        // 2️⃣ Fallback legacy: hero
        if position == hero.position {
            return hero.stackBB
        }

        // 3️⃣ Si no existe info, nil
        return nil
    }
}

enum GameType: String, Codable {
    case cash = "Cash"
    case tournament = "Tournament"
    case sitAndGo = "SitAndGo"
}

enum Difficulty: String, Codable {
    case easy = "Easy"
    case medium = "Medium"
    case hard = "Hard"
}

struct Blinds: Codable {
    let smallBlind: Double
    let bigBlind: Double
}

struct Hero: Codable {
    let position: Position
    let stackBB: Double
    let holeCards: [String]
}

struct PlayerStack: Codable {
    let position: Position
    let stackBB: Double
}

struct Pot: Codable {
    let currentSizeBB: Double
}

struct PlayerAction: Codable {
    let position: Position
    let action: ActionType
    let sizeBB: Double?
}

struct AvailableAction: Codable {
    let type: ActionType
    let costBB: Double?
    let sizeOptionsBB: [Double]?
}

struct CorrectAction: Codable {
    let type: ActionType
    let sizeBB: Double?
}

struct Explanation: Codable {
    let summary: String
    let spanishSummary: String?
    let details: [String]
    let spanishDetails: [String]?
    let whyNotOthers: [String: String]
    let spanishWhyNotOthers: [String: String]?
    
    var localizedSummary: String {
        let lang = Locale.current.language.languageCode?.identifier ?? "en"
        if lang == "es", let es = spanishSummary { return es }
        return summary
    }
    
    var localizedDetails: [String] {
        let lang = Locale.current.language.languageCode?.identifier ?? "en"
        if lang == "es", let es = spanishDetails { return es }
        return details
    }
    
    var localizedWhyNotOthers: [String: String] {
        let lang = Locale.current.language.languageCode?.identifier ?? "en"
        if lang == "es", let es = spanishWhyNotOthers { return es }
        return whyNotOthers
    }
}

enum ActionType: String, Codable {
    case fold, call, raise, bet, allIn = "all-in"
}

enum Position: String, Codable, CaseIterable, Identifiable {
    var id: String { rawValue }
    
    case UTG
    case UTG1 = "UTG+1"
    case MP
    case MP1 = "MP+1"
    case CO
    case BTN
    case SB
    case BB
}

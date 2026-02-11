//
//  SeatModel.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 6/2/26.
//

import Foundation

struct SeatModel {
    let position: Position
    let stack: Double?
    let isHero: Bool
    let action: PlayerAction?
    let isLastAggressor: Bool
    let aggressionType: AggressionType?
}

enum AggressionType {
    case open
    case threeBet
    case fourBet
    case reRaise
}

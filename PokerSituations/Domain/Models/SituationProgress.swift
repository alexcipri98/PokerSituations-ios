//
//  SituationProgress.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 6/2/26.
//

import Foundation

struct SituationProgress: Codable {
    let situationID: String
    var attempts: Int
    var correct: Int
}

//
//  SituationRepository.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 6/2/26.
//

import Foundation

protocol SituationRepository {
    func loadAll() -> [PokerSituation]
}

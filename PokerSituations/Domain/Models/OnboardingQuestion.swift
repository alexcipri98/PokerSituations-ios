//
//  OnboardingQuestion.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 13/2/26.
//

import Foundation

struct OnboardingQuestion: Identifiable {
    let id: Int
    let icon: String
    let category: String
    let question: String
    let options: [String]
}


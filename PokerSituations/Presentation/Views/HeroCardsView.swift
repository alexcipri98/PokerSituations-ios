//
//  HeroCardsView.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 6/2/26.
//

import SwiftUI

struct HeroCardsView: View {
    let hero: Hero
    let pot: Pot

    var body: some View {
        HStack {
            VStack {
                Text(L10n.yourCards)
                    .padding(.vertical, 8)
                    .font(.caption2)
                    .foregroundColor(.gray)
                    .tracking(1)
                    
                HStack(spacing: 8) {
                    ForEach(hero.holeCards, id: \.self) {
                        CardView(card: $0)
                    }
                }
            }

            Spacer()
        }
    }
}

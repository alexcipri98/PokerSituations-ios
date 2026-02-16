//
//  HeroCardsView.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 6/2/26.
//

import SwiftUI

struct HeroCardsView: View {
    let hero: Hero

    var body: some View {
        HStack(spacing: 20) {
            // Hero's hole cards in V shape
            ZStack {
                if hero.holeCards.count >= 2 {
                    CardView(card: hero.holeCards[0])
                        .scaleEffect(1.15)
                        .rotationEffect(.degrees(-8), anchor: .bottom)
                        .offset(x: -22)

                    CardView(card: hero.holeCards[1])
                        .scaleEffect(1.15)
                        .rotationEffect(.degrees(8), anchor: .bottom)
                        .offset(x: 22)
                }
            }
            .frame(width: 120)

            // Position badge + stack
            VStack(alignment: .leading, spacing: 6) {
                Text(hero.position.rawValue)
                    .font(.system(size: 12, weight: .bold))
                    .foregroundColor(PokerColors.accent)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 3)
                    .background(
                        RoundedRectangle(cornerRadius: 6)
                            .fill(PokerColors.accent.opacity(0.15))
                    )

                Text("\(hero.stackBB, specifier: "%.0f") bb")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(PokerColors.textPrimary)
            }
        }
        .frame(maxWidth: .infinity)
    }
}

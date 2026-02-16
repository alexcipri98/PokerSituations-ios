//
//  CardView.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 6/2/26.
//

import SwiftUI

struct CardView: View {
    let card: String

    var body: some View {
        VStack(spacing: 2) {
            Text(rank)
                .font(.system(size: 22, weight: .bold))
                .foregroundColor(color)

            Text(suitSymbol)
                .font(.system(size: 20))
                .foregroundColor(color)
        }
        .frame(width: 44, height: 60)
        .background(
            RoundedRectangle(cornerRadius: 10)
                .fill(Color.white)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 10)
                .stroke(Color.black.opacity(0.1), lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.15), radius: 4, x: 0, y: 2)
    }

    // MARK: - Computed properties

    private var rank: String {
        String(card.dropLast())
    }

    private var suit: String {
        String(card.suffix(1))
    }

    private var suitSymbol: String {
        switch suit {
        case "s": return "♠"
        case "h": return "♥"
        case "d": return "♦"
        case "c": return "♣"
        default: return "?"
        }
    }

    private var color: Color {
        switch suit {
        case "h", "d":
            return PokerColors.suitRed
        default:
            return PokerColors.suitBlack
        }
    }
}

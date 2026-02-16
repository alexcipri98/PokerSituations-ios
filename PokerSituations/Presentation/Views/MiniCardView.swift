//
//  MiniCardView.swift
//  PokerSituations
//

import SwiftUI

struct MiniCardView: View {
    let card: String

    var body: some View {
        VStack(spacing: 0) {
            Text(rank)
                .font(.system(size: 12, weight: .bold))
                .foregroundColor(color)

            Text(suitSymbol)
                .font(.system(size: 10))
                .foregroundColor(color)
        }
        .frame(width: 24, height: 32)
        .background(
            RoundedRectangle(cornerRadius: 5)
                .fill(Color.white)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 5)
                .stroke(Color.black.opacity(0.1), lineWidth: 0.5)
        )
        .shadow(color: .black.opacity(0.2), radius: 2, x: 0, y: 1)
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

//
//  MiniCardView.swift
//  PokerSituations
//

import SwiftUI

struct MiniCardView: View {
    let card: String

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: PSTokens.Dimensions.cardMiniCorner)
                .fill(LinearGradient(
                    colors: [PSTokens.Colors.cardStockTop, PSTokens.Colors.cardStockBottom],
                    startPoint: .top,
                    endPoint: .bottom
                ))
                .overlay(
                    RoundedRectangle(cornerRadius: PSTokens.Dimensions.cardMiniCorner)
                        .stroke(PSTokens.Colors.cardOuterBorder, lineWidth: PSTokens.Dimensions.borderHairline)
                )

            VStack(spacing: 0) {
                Text(rank)
                    .font(PSTokens.Typography.cardRankMini)
                    .foregroundColor(color)

                Text(suitSymbol)
                    .font(PSTokens.Typography.cardSuitMini)
                    .foregroundColor(color)
            }
        }
        .frame(width: PSTokens.Dimensions.cardMiniWidth, height: PSTokens.Dimensions.cardMiniHeight)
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

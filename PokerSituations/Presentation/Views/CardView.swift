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
        ZStack {
            RoundedRectangle(cornerRadius: PSTokens.Dimensions.cardDefaultCorner)
                .fill(LinearGradient(
                    colors: [PSTokens.Colors.cardStockTop, PSTokens.Colors.cardStockBottom],
                    startPoint: .top,
                    endPoint: .bottom
                ))
                .overlay(
                    RoundedRectangle(cornerRadius: PSTokens.Dimensions.cardDefaultCorner)
                        .stroke(PSTokens.Colors.cardOuterBorder, lineWidth: PSTokens.Dimensions.borderCard)
                )

            RoundedRectangle(cornerRadius: PSTokens.Dimensions.cardDefaultCorner)
                .inset(by: PSTokens.Dimensions.cardInnerInset)
                .stroke(PSTokens.Colors.cardInnerBorder, lineWidth: PSTokens.Dimensions.borderHairline)

            VStack(spacing: 2) {
                Text(rank)
                    .font(PSTokens.Typography.cardRankDefault)
                    .foregroundColor(color)

                Text(suitSymbol)
                    .font(PSTokens.Typography.cardSuitDefault)
                    .foregroundColor(color)
            }
        }
        .frame(width: PSTokens.Dimensions.cardDefaultWidth, height: PSTokens.Dimensions.cardDefaultHeight)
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

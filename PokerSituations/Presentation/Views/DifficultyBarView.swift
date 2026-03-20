//
//  DifficultyBarView.swift
//  PokerSituations
//

import SwiftUI

struct DifficultyBarView: View {
    let difficulty: Difficulty

    var body: some View {
        HStack(spacing: PSTokens.Dimensions.difficultyItemSpacing) {
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: PSTokens.Dimensions.cornerProgress)
                        .fill(PSTokens.Colors.difficultyTrackBg)
                        .frame(height: PSTokens.Dimensions.difficultyBarHeight)

                    RoundedRectangle(cornerRadius: PSTokens.Dimensions.cornerProgress)
                        .fill(difficultyColor)
                        .frame(width: geo.size.width * fillAmount, height: PSTokens.Dimensions.difficultyBarHeight)
                }
            }
            .frame(width: PSTokens.Dimensions.difficultyBarWidth, height: PSTokens.Dimensions.difficultyBarHeight)

            Text(difficulty.rawValue.uppercased())
                .font(PSTokens.Typography.labelSmall)
                .foregroundColor(difficultyColor)
        }
    }

    private var fillAmount: CGFloat {
        switch difficulty {
        case .easy: return PSTokens.Dimensions.difficultyEasyFill
        case .medium: return PSTokens.Dimensions.difficultyMediumFill
        case .hard: return PSTokens.Dimensions.difficultyHardFill
        }
    }

    private var difficultyColor: Color {
        switch difficulty {
        case .easy: return PokerColors.difficultyEasy
        case .medium: return PokerColors.difficultyMedium
        case .hard: return PokerColors.difficultyHard
        }
    }
}

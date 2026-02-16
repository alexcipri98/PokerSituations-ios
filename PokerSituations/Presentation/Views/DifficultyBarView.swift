//
//  DifficultyBarView.swift
//  PokerSituations
//

import SwiftUI

struct DifficultyBarView: View {
    let difficulty: Difficulty

    var body: some View {
        HStack(spacing: 8) {
            // Progress bar
            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 3)
                        .fill(Color.white.opacity(0.1))
                        .frame(height: 6)

                    RoundedRectangle(cornerRadius: 3)
                        .fill(difficultyColor)
                        .frame(width: geo.size.width * fillAmount, height: 6)
                }
            }
            .frame(width: 60, height: 6)

            Text(difficulty.rawValue.uppercased())
                .font(.system(size: 11, weight: .bold))
                .foregroundColor(difficultyColor)
        }
    }

    private var fillAmount: CGFloat {
        switch difficulty {
        case .easy: return 0.33
        case .medium: return 0.66
        case .hard: return 1.0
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

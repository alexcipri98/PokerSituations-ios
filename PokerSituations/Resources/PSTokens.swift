// MARK: - PSTokens
// Semantic design tokens for iOS. Colors delegate to PokerColors to avoid duplication.

import SwiftUI

enum PSTokens {

    // MARK: - Colors
    enum Colors {
        // PlayingCard
        static let cardStockTop: Color          = .white
        static let cardStockBottom: Color       = Color(red: 0.95, green: 0.95, blue: 0.95)
        static let cardOuterBorder: Color       = Color.black.opacity(0.10)
        static let cardInnerBorder: Color       = Color.gray.opacity(0.20)
        static let suitRed: Color               = PokerColors.suitRed
        static let suitBlack: Color             = PokerColors.suitBlack

        // DifficultyBadge
        static let difficultyEasy: Color        = PokerColors.difficultyEasy
        static let difficultyMedium: Color      = PokerColors.difficultyMedium
        static let difficultyHard: Color        = PokerColors.difficultyHard
        static let difficultyTrackBg: Color     = Color.white.opacity(0.10)

        // General
        static let accent: Color                = PokerColors.accent
        static let textOnAccent: Color          = Color(hex: 0x05262F)
        static let textPrimary: Color           = PokerColors.textPrimary
        static let textSecondary: Color         = PokerColors.textSecondary
        static let textDisabled: Color          = Color.white.opacity(0.30)
        static let glassBase: Color             = PokerColors.glassBackground
        static let white: Color                 = .white
    }

    // MARK: - Dimensions
    enum Dimensions {
        // PlayingCard sizes
        static let cardMiniWidth: CGFloat       = 24
        static let cardMiniHeight: CGFloat      = 32
        static let cardDefaultWidth: CGFloat    = 44
        static let cardDefaultHeight: CGFloat   = 60
        static let cardHeroWidth: CGFloat       = 48
        static let cardHeroHeight: CGFloat      = 64
        static let cardLargeWidth: CGFloat      = 56
        static let cardLargeHeight: CGFloat     = 80

        // PlayingCard style
        static let cardDefaultCorner: CGFloat   = 6
        static let cardMiniCorner: CGFloat      = 4
        static let cardInnerInset: CGFloat      = 3
        static let borderCard: CGFloat          = 1
        static let borderHairline: CGFloat      = 0.5
        static let borderSelectedHairline: CGFloat = 1.5

        // DifficultyBadge
        static let difficultyBarWidth: CGFloat  = 80
        static let difficultyBarHeight: CGFloat = 6
        static let difficultyEasyFill: CGFloat  = 0.33
        static let difficultyMediumFill: CGFloat = 0.66
        static let difficultyHardFill: CGFloat  = 1.0
        static let difficultyItemSpacing: CGFloat = 8
        static let cornerProgress: CGFloat      = 3

        // PSButton
        static let buttonHeight: CGFloat        = 48
        static let cornerButton: CGFloat        = 24
        static let elevationCard: CGFloat       = 4

        // PSFilterChip / Cards
        static let cornerCard: CGFloat          = 8
        static let iconTextGap: CGFloat         = 8
        static let chipSpacing: CGFloat         = 6
    }

    // MARK: - Typography
    enum Typography {
        static let labelSmall: Font     = .system(size: 11, weight: .bold)
        static let labelMedium: Font    = .system(size: 12, weight: .medium)
        static let labelLarge: Font     = .system(size: 15, weight: .bold)
        static let body: Font           = .system(size: 14)
        static let bodyMedium: Font     = .system(size: 16, weight: .medium)
        static let headline: Font       = .system(size: 17, weight: .semibold)
        static let caption: Font        = .system(size: 11)
        static let titleLarge: Font     = .system(size: 22, weight: .bold)
        static let pokerCard: Font      = .system(size: 20)

        // PlayingCard specific
        static let cardRankDefault: Font = .system(size: 22, weight: .bold)
        static let cardSuitDefault: Font = .system(size: 20)
        static let cardRankMini: Font   = .system(size: 12, weight: .bold)
        static let cardSuitMini: Font   = .system(size: 10)
    }
}

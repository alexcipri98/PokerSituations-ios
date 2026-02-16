// MARK: - Poker Color Palette
// Single source of truth — shared with Android

import SwiftUI

enum Palette {
    
    // MARK: Screen / Surface
    static let screenBackground     = Color(hex: 0x151A22)
    
    // MARK: Felt Table
    static let feltCenter           = Color(hex: 0x1E4F36)
    static let feltMid              = Color(hex: 0x163D2A)
    static let feltEdge             = Color(hex: 0x0F2E1F)
    static let feltBorderRing       = Color(hex: 0x2A6B45)
    static let feltShadow           = Color(hex: 0x0E3B2E)
    
    // MARK: Accent (Cyan Electric)
    static let cyan                 = Color(hex: 0x00D2FF)
    
    // MARK: Premium (Metallic Gold)
    static let gold                 = Color(hex: 0xFFD700)
    static let goldLight            = Color(hex: 0xFFE54C)
    static let textOnGold           = Color(hex: 0x1A1400)
    
    // MARK: Actions
    static let green                = Color(hex: 0x2E7D32)
    static let greenLight           = Color(hex: 0x4CAF50)
    static let greenBright          = Color(hex: 0x66BB6A)
    static let orange               = Color(hex: 0xFF9800)
    static let orangeDark           = Color(hex: 0xFB8C00)
    
    // MARK: Blind Chips
    static let blindChip            = Color(hex: 0x90A4AE)
    static let blindChipLight       = Color(hex: 0xB0BEC5)
    static let blindChipDot         = Color(hex: 0x7F8C8D)
    
    // MARK: Difficulty
    static let difficultyEasy       = Color(hex: 0x2ECC71)
    static let difficultyMedium     = Color(hex: 0x2979FF)
    static let difficultyHard       = Color(hex: 0xE53935)
    
    // MARK: Feedback
    static let correctGreen         = Color(hex: 0x2ECC71)
    static let incorrectRed         = Color(hex: 0xE74C3C)
    
    // MARK: Card Suits
    static let suitRed              = Color(hex: 0xE74C3C)
    static let suitBlack            = Color(hex: 0x1A1A1A)
    
    // MARK: Misc
    static let seatFoldText         = Color(hex: 0x666666)
    static let textSecondary        = Color(hex: 0x8E8E93)
}

// MARK: - Semantic Tokens (Dark Theme)

enum PokerColors {
    
    // Surface
    static let screenBackground     = Palette.screenBackground
    static let statusBar            = Palette.screenBackground
    
    // Text
    static let textPrimary          = Color.white
    static let textSecondary        = Palette.textSecondary
    
    // Accent
    static let accent               = Palette.cyan
    static let accentOnBackground   = Palette.cyan
    
    // Premium
    static let premiumGold          = Palette.gold
    static let premiumGoldLight     = Palette.goldLight
    static let textOnGold           = Palette.textOnGold
    
    // Felt Table
    static let feltCenter           = Palette.feltCenter
    static let feltMid              = Palette.feltMid
    static let feltEdge             = Palette.feltEdge
    static let feltBorderRing       = Palette.feltBorderRing
    static let feltShadow           = Palette.feltShadow
    
    // Glass / Frosted
    static let glassBackground      = Color.white.opacity(0.10)
    static let glassBackgroundLight = Color.white.opacity(0.15)
    static let glassBorder          = Color.white.opacity(0.18)
    static let glassBorderLight     = Color.white.opacity(0.25)
    
    // Player Seat
    static let seatFoldBackground   = Color.white.opacity(0.06)
    static let seatFoldBorder       = Color.white.opacity(0.10)
    static let seatFoldText         = Palette.seatFoldText
    static let seatFoldChipBg       = Color.white.opacity(0.08)
    static let heroInnerBorder      = Color.white.opacity(0.85)
    
    // Actions
    static let actionCall           = Palette.green
    static let actionCallLight      = Palette.greenLight
    static let actionCallBright     = Palette.greenBright
    static let actionOpen           = Palette.orange
    static let actionRaise          = Palette.orangeDark
    static let actionRaiseLight     = Palette.orange
    
    // Blind Chips
    static let blindChip            = Palette.blindChip
    static let blindChipLight       = Palette.blindChipLight
    static let blindChipDot         = Palette.blindChipDot
    
    // Difficulty
    static let difficultyEasy       = Palette.difficultyEasy
    static let difficultyMedium     = Palette.difficultyMedium
    static let difficultyHard       = Palette.difficultyHard
    
    // Feedback
    static let correctGreen         = Palette.correctGreen
    static let incorrectRed         = Palette.incorrectRed
    
    // Pot
    static let potChipGreen         = Palette.correctGreen
    
    // Card Suits
    static let suitRed              = Palette.suitRed
    static let suitBlack            = Palette.suitBlack
    
    static func difficultyColor(_ difficulty: String) -> Color {
        switch difficulty {
        case "Easy":   return difficultyEasy
        case "Medium": return difficultyMedium
        case "Hard":   return difficultyHard
        default:       return difficultyMedium
        }
    }
}

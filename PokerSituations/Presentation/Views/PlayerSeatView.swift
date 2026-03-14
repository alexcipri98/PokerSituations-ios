import SwiftUI

struct PlayerSeatView: View {
    let seat: SeatModel
    var holeCards: [String]? = nil

    private let circleSize: CGFloat = 44

    var body: some View {
        VStack(spacing: 6) {
            // Circle with position text
            ZStack {
                Circle()
                    .fill(PokerColors.feltEdge)
                    .frame(width: circleSize, height: circleSize)

                Circle()
                    .stroke(strokeColor, lineWidth: strokeWidth)
                    .frame(width: circleSize, height: circleSize)
                    .shadow(color: strokeColor.opacity(0.5), radius: seat.isHero || seat.isLastAggressor ? 4 : 0)

                Text(seat.position.rawValue)
                    .font(.system(size: 11, weight: .semibold))
                    .foregroundColor(.white)
            }

            // Stack below the circle
            if let stack = seat.stack {
                Text("\(stack, specifier: "%.0f") bb")
                    .font(.system(size: 10))
                    .foregroundColor(.white)
            }

            // Hero's hole cards below the stack
            if let cards = holeCards {
                HStack(spacing: 3) {
                    ForEach(cards, id: \.self) { card in
                        MiniCardView(card: card)
                    }
                }
            }

            // Action badge below stack
            actionBadge
        }
        .opacity(seat.action?.action == .fold ? 0.4 : 1.0)
    }

    // MARK: - Action badge

    @ViewBuilder
    private var actionBadge: some View {
        if let action = seat.action {
            switch action.action {
            case .fold:
                Text(L10n.actionFold)
                    .font(.system(size: 9, weight: .medium))
                    .foregroundColor(PokerColors.seatFoldText)

            case .raise:
                Text(aggressionLabel)
                    .font(.system(size: 9, weight: .bold))
                    .foregroundColor(badgeColor)

            case .call:
                Text(L10n.actionCall)
                    .font(.system(size: 9, weight: .bold))
                    .foregroundColor(PokerColors.actionCallLight)

            default:
                EmptyView()
            }
        }
    }

    // MARK: - Styling helpers

    private var strokeColor: Color {
        if seat.isHero {
            return PokerColors.accent // bright cyan for hero
        }
        if seat.isLastAggressor {
            return PokerColors.actionOpen // bright orange for aggressor
        }
        if let action = seat.action {
            switch action.action {
            case .call:
                return PokerColors.actionCallLight // green for call
            case .raise, .bet, .allIn:
                return PokerColors.actionOpen // orange for raise
            case .fold:
                return PokerColors.textSecondary.opacity(0.3)
            default:
                return PokerColors.blindChip
            }
        }
        // No action yet → visible gray ring
        return PokerColors.blindChip
    }

    private var strokeWidth: CGFloat {
        if seat.isHero { return 3.0 }
        if seat.isLastAggressor { return 2.5 }
        if let action = seat.action {
            switch action.action {
            case .call, .raise, .bet, .allIn:
                return 2.0
            case .fold:
                return 1.2
            default:
                return 1.8
            }
        }
        return 1.8
    }

    private var aggressionLabel: String {
        switch seat.aggressionType {
        case .open: return L10n.actionOpen
        case .threeBet: return L10n.action3Bet
        case .fourBet: return L10n.action4Bet
        case .reRaise: return L10n.actionReRaise
        default: return ""
        }
    }

    private var badgeColor: Color {
        switch seat.aggressionType {
        case .open:
            return PokerColors.actionOpen
        case .threeBet:
            return PokerColors.incorrectRed
        case .fourBet:
            return .purple
        case .reRaise:
            return .pink
        default:
            return .clear
        }
    }
}

import SwiftUI

struct PlayerSeatView: View {
    let seat: SeatModel

    private let circleSize: CGFloat = 44

    var body: some View {
        VStack(spacing: 6) {
            // Circle with position text
            ZStack {
                Circle()
                    .fill(Color(hex: "#1C2C2A"))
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
                    .foregroundColor(.gray)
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
                    .foregroundColor(.gray)

            case .raise:
                Text(aggressionLabel)
                    .font(.system(size: 9, weight: .bold))
                    .foregroundColor(badgeColor)

            case .call:
                Text(L10n.actionCall)
                    .font(.system(size: 9, weight: .bold))
                    .foregroundColor(.green)

            default:
                EmptyView()
            }
        }
    }

    // MARK: - Styling helpers

    private var strokeColor: Color {
        if seat.isHero {
            return Color(hex: "#00E5FF") // bright cyan for hero
        }
        if seat.isLastAggressor {
            return Color(hex: "#FF9500") // bright orange for aggressor
        }
        return Color.gray.opacity(0.4)
    }

    private var strokeWidth: CGFloat {
        if seat.isHero { return 3.0 }
        if seat.isLastAggressor { return 2.5 }
        return 1.2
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
            return .orange
        case .threeBet:
            return .red
        case .fourBet:
            return .purple
        case .reRaise:
            return .pink
        default:
            return .clear
        }
    }
}

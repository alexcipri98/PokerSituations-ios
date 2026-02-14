//
//  PokerTableView.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 6/2/26.
//

import SwiftUI

struct PokerTableView: View {
    let situation: PokerSituation
    @State private var animateRaise = false
    var body: some View {
        GeometryReader { geo in
            let tableWidth = geo.size.width - 20
            let tableHeight = tableWidth * 1.2   // poker-table aspect ratio

            ZStack {
                ZStack {
                    // Base table
                    RoundedRectangle(cornerRadius: tableHeight / 6)
                        .fill(Color(hex: "#02070B"))
                        .frame(width: tableWidth, height: tableHeight)

                    // Outer glow stroke
                    RoundedRectangle(cornerRadius: tableHeight / 2)
                        .stroke(
                            LinearGradient(
                                colors: [
                                    Color.green.opacity(0.35),
                                    Color.clear
                                ],
                                startPoint: .top,
                                endPoint: .bottom
                            ),
                            lineWidth: 2
                        )
                        .frame(width: tableWidth * 0.96,
                               height: tableHeight * 0.92)

                    // Inner felt
                    RoundedRectangle(cornerRadius: tableHeight / 2)
                        .fill(
                            RadialGradient(
                                colors: [
                                    Color(hex: "#0B1F1A"),
                                    Color(hex: "#02070B")
                                ],
                                center: .center,
                                startRadius: 10,
                                endRadius: tableWidth
                            )
                        )
                        .frame(width: tableWidth * 0.92,
                               height: tableHeight * 0.88)
                }

                ForEach(seats(), id: \.position) { seat in
                    let seatPoint = position(for: seat.position,
                                              in: CGSize(width: tableWidth,
                                                         height: tableHeight))

                    PlayerSeatView(seat: seat)
                        .position(seatPoint)

                    if let amount = chipAmount(for: seat) {
                        let center = CGPoint(x: tableWidth / 2, y: tableHeight / 2)

                        let dx = center.x - seatPoint.x
                        let dy = center.y - seatPoint.y

                        let length = max(sqrt(dx * dx + dy * dy), 1)
                        let ux = dx / length
                        let uy = dy / length

                        let offset: CGFloat = 68

                        BetChipView(amount: amount)
                            .position(
                                x: seatPoint.x + ux * offset,
                                y: seatPoint.y + uy * offset
                            )
                    }
                }

                VStack(spacing: 2) {
                    Text(L10n.currentPot)
                        .font(.caption2)
                        .foregroundColor(.gray)

                    Text("\(situation.pot.currentSizeBB, specifier: "%.1f") bb")
                        .font(.headline)
                        .foregroundColor(.white)
                }
                .scaleEffect(animateRaise ? 1.0 : 0.85)
                .opacity(animateRaise ? 1 : 0)
            }
            .frame(width: tableWidth, height: tableHeight)
            .position(
                x: geo.size.width / 2,
                y: tableHeight / 2 + 12
            )
        }
        .frame(height: 340)
        .onAppear {
            if lastAggressor() != nil {
                withAnimation(.easeOut(duration: 0.8)) {
                    animateRaise = true
                }
            }
        }
    }

    func seats() -> [SeatModel] {
        let lastAgg = lastAggressor()

        return Position.allCases.map { pos in
            let action = situation.preflopAction.first { $0.position == pos }
            let stack: Double? =
            situation.stack(for: pos)
            return SeatModel(
                position: pos,
                stack: stack,
                isHero: pos == situation.hero.position,
                action: action,
                isLastAggressor: pos == lastAgg,
                aggressionType: action.map { aggressionType(for: $0) }
            )
        }
    }

    func lastAggressor() -> Position? {
        let aux = situation.preflopAction
            .reversed()
            .first { action in
                switch action.action {
                case .raise, .bet, .allIn:
                    return true
                default:
                    return false
                }
            }
        return aux?.position
    }

    func position(for position: Position, in size: CGSize) -> CGPoint {
        let center = CGPoint(x: size.width / 2, y: size.height / 2)

        // Elliptical table radii (wider than tall)
        let rx = size.width * 0.42
        let ry = size.height * 0.46

        // Angles tuned to match Figma / real poker table
        let angles: [Position: Double] = [
            .MP1: -90,     // Hero (top center)
            .CO: -45,
            .BTN: 0,
            .SB: 45,
            .BB: 90,
            .UTG: 135,
            .UTG1: 180,
            .MP: -135
        ]

        let degrees = angles[position] ?? 0
        let radians = degrees * .pi / 180

        return CGPoint(
            x: center.x + CoreGraphics.cos(radians) * rx,
            y: center.y + sin(radians) * ry
        )
    }

    func aggressionType(for action: PlayerAction) -> AggressionType {
        let raisesBefore = situation.preflopAction
            .prefix { $0.position != action.position }
            .filter { $0.action == .raise || $0.action == .bet || $0.action == .allIn }
            .count

        switch raisesBefore {
        case 0: return .open
        case 1: return .threeBet
        case 2: return .fourBet
        default: return .reRaise
        }
    }
}

    func chipAmount(for seat: SeatModel) -> Double? {
        if let action = seat.action,
           let amount = action.sizeBB,
           action.action != .fold {
            return amount
        }

        switch seat.position {
        case .SB:
            return 0.5
        case .BB:
            return 1.0
        default:
            return nil
        }
    }

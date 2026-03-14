//
//  File.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 7/2/26.
//

import SwiftUI

struct BetChipView: View {
    let amount: Double

    private let chipSize: CGFloat = 14

    var body: some View {
        HStack(spacing: 4) {
            PokerChipStack(size: chipSize)

            Text("\(amount, specifier: amount == amount.rounded() ? "%.0f" : "%.1f") bb")
                .font(.system(size: 10, weight: .medium))
                .foregroundColor(.white)
        }
    }
}

// MARK: - Stacked poker chips (3 chips of different colors)

struct PokerChipStack: View {
    let size: CGFloat

    private let colors: [(main: String, stripe: String)] = [
        ("#2E7D32", "#FFFFFF"),  // green chip (bottom)
        ("#C62828", "#FFFFFF"),  // red chip (middle)
        ("#1565C0", "#FFFFFF"),  // blue chip (top)
    ]

    var body: some View {
        ZStack {
            ForEach(0..<colors.count, id: \.self) { i in
                PokerChipIcon(
                    size: size,
                    chipColor: Color(hex: colors[i].main),
                    stripeColor: Color(hex: colors[i].stripe)
                )
                .offset(x: CGFloat(i) * -2, y: CGFloat(colors.count - 1 - i) * 3)
            }
        }
        .frame(width: size + 6, height: size + 8)
    }
}

// MARK: - Single poker chip vector icon

struct PokerChipIcon: View {
    let size: CGFloat
    var chipColor: Color
    var stripeColor: Color

    var body: some View {
        ZStack {
            // Base
            Circle()
                .fill(chipColor)
                .frame(width: size, height: size)

            // Inner darker ring
            Circle()
                .fill(Color.black.opacity(0.15))
                .frame(width: size * 0.65, height: size * 0.65)

            // Inner colored center
            Circle()
                .fill(chipColor)
                .frame(width: size * 0.5, height: size * 0.5)

            // Edge notches (6 stripes around the edge)
            ForEach(0..<6, id: \.self) { i in
                let angle = Double(i) * 60.0
                Capsule()
                    .fill(stripeColor.opacity(0.85))
                    .frame(width: size * 0.1, height: size * 0.22)
                    .offset(y: -size * 0.4)
                    .rotationEffect(.degrees(angle))
            }

            // Inner ring border
            Circle()
                .stroke(stripeColor.opacity(0.4), lineWidth: size * 0.04)
                .frame(width: size * 0.52, height: size * 0.52)
        }
        .frame(width: size, height: size)
        .shadow(color: .black.opacity(0.4), radius: 1, y: 1)
    }
}

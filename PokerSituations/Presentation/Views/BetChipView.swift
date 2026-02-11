//
//  File.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 7/2/26.
//

import SwiftUI

struct BetChipView: View {
    let amount: Double

    var body: some View {
        Text("\(amount, specifier: "%.1f")bb")
            .font(.caption2)
            .fontWeight(.bold)
            .foregroundColor(.white)
            .padding(6)
            .background(
                Capsule()
                    .fill(Color.green.opacity(0.85))
            )
            .shadow(radius: 3)
    }
}

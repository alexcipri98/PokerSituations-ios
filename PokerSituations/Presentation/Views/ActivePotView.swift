//
//  ActivePotView.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 6/2/26.
//

import SwiftUI

struct ActivePotView: View {
    let pot: Pot

    var body: some View {
        VStack(alignment: .trailing, spacing: 4) {
            Text(L10n.activePot)
                .font(.caption2)
                .foregroundColor(.gray)
                .tracking(1)

            Text("\(pot.currentSizeBB, specifier: "%.1f")bb")
                .font(.title3)
                .fontWeight(.bold)
                .foregroundColor(Color(hex: "#00D084"))
        }
    }
}

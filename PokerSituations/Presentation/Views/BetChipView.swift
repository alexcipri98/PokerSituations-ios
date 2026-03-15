//
//  File.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 7/2/26.
//

import SwiftUI

struct BetChipView: View {
    let amount: Double

    private let chipSize: CGFloat = 16

    var body: some View {
        HStack(spacing: 4) {
            Image("ic_chip")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: chipSize, height: chipSize)

            Text("\(amount, specifier: amount == amount.rounded() ? "%.0f" : "%.1f") bb")
                .font(.system(size: 10, weight: .medium))
                .foregroundColor(.white)
        }
    }
}


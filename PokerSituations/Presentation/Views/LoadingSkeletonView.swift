//
//  LoadingSkeletonView.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 7/2/26.
//

import SwiftUI

struct LoadingSkeletonView: View {

    var body: some View {
        VStack(spacing: 20) {

            // Header placeholder
            RoundedRectangle(cornerRadius: 14)
                .fill(Color.white.opacity(0.08))
                .frame(height: 56)

            // Poker table placeholder
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.white.opacity(0.06))
                .frame(height: 260)

            // Cards + pot row
            HStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.white.opacity(0.08))
                    .frame(width: 90, height: 120)

                Spacer()

                RoundedRectangle(cornerRadius: 10)
                    .fill(Color.white.opacity(0.08))
                    .frame(width: 90, height: 40)
            }

            // Action buttons placeholder
            HStack(spacing: 12) {
                ForEach(0..<3, id: \.self) { _ in
                    RoundedRectangle(cornerRadius: 14)
                        .fill(Color.white.opacity(0.1))
                        .frame(height: 52)
                }
            }
        }
        .padding()
        .redacted(reason: .placeholder)
    }
}

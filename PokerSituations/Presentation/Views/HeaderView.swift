//
//  HeaderView.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 6/2/26.
//

import SwiftUI

struct HeaderView: View {
    let situation: PokerSituation
    var onStatsTapped: (() -> Void)? = nil

    var body: some View {
        HStack {
            Spacer()

            if let onStatsTapped {
                Button(action: onStatsTapped) {
                    HStack(spacing: 6) {
                        Image(systemName: "chart.bar.fill")
                            .font(.system(size: 13, weight: .semibold))
                        
                        Text("Stats")
                            .font(.system(size: 13, weight: .semibold))
                    }
                    .foregroundColor(Color(hex: "#00C896"))
                    .padding(.horizontal, 14)
                    .padding(.vertical, 8)
                    .background(
                        Capsule()
                            .fill(Color(hex: "#00C896").opacity(0.12))
                            .overlay(
                                Capsule()
                                    .strokeBorder(Color(hex: "#00C896").opacity(0.3), lineWidth: 1)
                            )
                    )
                }
            }
        }
    }
}

//
//  HeaderView.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 6/2/26.
//

import SwiftUI

struct HeaderView: View {
    let situation: PokerSituation

    var body: some View {
        HStack {
            Spacer()

            Text(situation.difficulty.rawValue.uppercased())
                .font(.caption2)
                .padding(6)
                .background(Color.orange.opacity(0.8))
                .cornerRadius(6)
        }
    }
}

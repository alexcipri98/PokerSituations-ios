//
//  HandRangeTablesView.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 13/2/26.
//

import SwiftUI

struct RangeEntry: Identifiable {
    let id = UUID()
    let position: String
    let openRange: String
    let threeBetRange: String
    let description: String
}

struct HandRangeTablesView: View {
    @Environment(\.dismiss) private var dismiss
    
    private let ranges: [RangeEntry] = [
        RangeEntry(
            position: "UTG",
            openRange: "~15%",
            threeBetRange: "~3%",
            description: "AA-TT, AKs-AJs, KQs, AKo"
        ),
        RangeEntry(
            position: "MP",
            openRange: "~18%",
            threeBetRange: "~4%",
            description: "AA-99, AKs-ATs, KQs-KJs, AKo-AJo"
        ),
        RangeEntry(
            position: "CO",
            openRange: "~27%",
            threeBetRange: "~6%",
            description: "AA-77, AKs-A2s, KQs-KTs, QJs-QTs, JTs, AKo-ATo, KQo"
        ),
        RangeEntry(
            position: "BTN",
            openRange: "~42%",
            threeBetRange: "~8%",
            description: "AA-55, A2s+, K2s+, Q5s+, J7s+, T7s+, 97s+, 87s, ATo+, KTo+, QTo+, JTo"
        ),
        RangeEntry(
            position: "SB",
            openRange: "~36%",
            threeBetRange: "~10%",
            description: "AA-66, A2s+, K4s+, Q7s+, J8s+, T8s+, 98s, ATo+, KTo+, QJo"
        ),
        RangeEntry(
            position: "BB",
            openRange: "Defend ~40%",
            threeBetRange: "~7%",
            description: "Defiende amplio vs BTN/SB. 3-bet con premium + bluffs polarizados"
        )
    ]
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [.black, Color(hex: "#0B1220")],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            ScrollView(.vertical, showsIndicators: false) {
                VStack(alignment: .leading, spacing: 20) {
                    header
                    
                    infoCard
                    
                    ForEach(ranges) { range in
                        RangeCard(entry: range)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 40)
            }
        }
    }
    
    private var header: some View {
        HStack(spacing: 14) {
            Button(action: { dismiss() }) {
                Image(systemName: "chevron.left")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.white)
                    .frame(width: 40, height: 40)
                    .background(Color.white.opacity(0.08))
                    .clipShape(Circle())
            }
            
            VStack(alignment: .leading, spacing: 2) {
                Text("TABLAS DE RANGO")
                    .font(.system(size: 22, weight: .black))
                    .foregroundColor(.white)
                
                Text("RANGOS PREFLOP POR POSICIÓN")
                    .font(.system(size: 11, weight: .semibold))
                    .tracking(1.5)
                    .foregroundColor(.white.opacity(0.4))
            }
            
            Spacer()
        }
        .padding(.top, 8)
    }
    
    private var infoCard: some View {
        HStack(spacing: 12) {
            Image(systemName: "info.circle.fill")
                .font(.system(size: 16))
                .foregroundColor(Color(hex: "#00C896").opacity(0.6))
            
            Text("Rangos aproximados para mesa de 6 jugadores (6-max). Ajusta según los tendencias de tus oponentes.")
                .font(.system(size: 12))
                .foregroundColor(.white.opacity(0.5))
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(14)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(Color(hex: "#00C896").opacity(0.06))
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .strokeBorder(Color(hex: "#00C896").opacity(0.12), lineWidth: 1)
                )
        )
    }
}

struct RangeCard: View {
    let entry: RangeEntry
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(entry.position)
                    .font(.system(size: 14, weight: .black))
                    .foregroundColor(.white)
                    .frame(width: 44, height: 44)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.white.opacity(0.1))
                    )
                
                Spacer()
                
                VStack(alignment: .trailing, spacing: 2) {
                    HStack(spacing: 4) {
                        Text("Open")
                            .font(.system(size: 11))
                            .foregroundColor(.white.opacity(0.4))
                        Text(entry.openRange)
                            .font(.system(size: 13, weight: .bold))
                            .foregroundColor(Color(hex: "#00C896"))
                    }
                    
                    HStack(spacing: 4) {
                        Text("3-Bet")
                            .font(.system(size: 11))
                            .foregroundColor(.white.opacity(0.4))
                        Text(entry.threeBetRange)
                            .font(.system(size: 13, weight: .bold))
                            .foregroundColor(Color(hex: "#F5A623"))
                    }
                }
            }
            
            Text(entry.description)
                .font(.system(size: 13))
                .foregroundColor(.white.opacity(0.6))
                .lineSpacing(3)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.white.opacity(0.04))
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .strokeBorder(Color.white.opacity(0.06), lineWidth: 1)
                )
        )
    }
}

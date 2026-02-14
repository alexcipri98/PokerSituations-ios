//
//  PokerTipsView.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 13/2/26.
//

import SwiftUI

struct PokerTip: Identifiable {
    let id = UUID()
    let title: String
    let content: String
    let category: String
    
    static let quickTips: [PokerTip] = [
        PokerTip(
            title: "Posición es poder",
            content: "Jugar en posición te da información extra sobre tus oponentes. Desde BTN y CO puedes abrir rangos más amplios porque actúas último postflop.",
            category: "FUNDAMENTOS"
        ),
        PokerTip(
            title: "Pot Odds básicas",
            content: "Si necesitas invertir 10€ para ganar un bote de 40€, tus pot odds son 4:1 (20%). Solo necesitas ganar 1 de cada 5 veces para que sea rentable.",
            category: "MATEMÁTICAS"
        ),
        PokerTip(
            title: "El concepto de 3-Bet",
            content: "Una 3-bet preflop muestra fuerza y reduce el campo. Hazla con manos premium y también como bluff con manos que tienen buen equity (como suited connectors).",
            category: "ESTRATEGIA"
        ),
        PokerTip(
            title: "Defiende tus ciegas",
            content: "No defiendas todas las manos desde BB, pero tampoco foldees demasiado. Contra un open de BTN, defiende con un rango amplio ya que tienes buen precio.",
            category: "CIEGAS"
        ),
        PokerTip(
            title: "Sizing del C-Bet",
            content: "En boards secos (ej: K♠ 7♦ 2♣) usa c-bets pequeñas (25-33% del bote). En boards conectados, usa sizings más grandes (66-75%) para proteger tu rango.",
            category: "POSTFLOP"
        ),
        PokerTip(
            title: "Fold Equity",
            content: "Un all-in no solo gana cuando tienes la mejor mano. La fold equity es el valor añadido de que tu oponente foldee. Con 15BB o menos, el push/fold es clave.",
            category: "TORNEOS"
        ),
        PokerTip(
            title: "ICM en burbuja",
            content: "Cerca de los premios, el valor de tus fichas cambia. Evita coinflips innecesarios y presiona a los stacks cortos que no pueden arriesgar su torneo.",
            category: "TORNEOS"
        ),
        PokerTip(
            title: "Bloqueo y desbloqueo",
            content: "Si tienes el A♠ en un board con 3 espadas, bloqueas el nut flush de tu oponente. Esto hace que tus bluffs sean más efectivos en esa situación.",
            category: "AVANZADO"
        )
    ]
}

struct PokerTipsView: View {
    @Environment(\.dismiss) private var dismiss
    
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
                    // Header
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
                            Text("CONSEJOS GTO")
                                .font(.system(size: 22, weight: .black))
                                .foregroundColor(.white)
                            
                            Text("ESTRATEGIA Y CONCEPTOS")
                                .font(.system(size: 11, weight: .semibold))
                                .tracking(1.5)
                                .foregroundColor(.white.opacity(0.4))
                        }
                        
                        Spacer()
                    }
                    .padding(.top, 8)
                    
                    ForEach(PokerTip.quickTips) { tip in
                        TipCard(tip: tip)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 40)
            }
        }
    }
}

struct TipCard: View {
    let tip: PokerTip
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(tip.category)
                .font(.system(size: 10, weight: .bold))
                .tracking(1.5)
                .foregroundColor(Color(hex: "#F5A623"))
            
            Text(tip.title)
                .font(.system(size: 17, weight: .bold))
                .foregroundColor(.white)
            
            Text(tip.content)
                .font(.system(size: 14))
                .foregroundColor(.white.opacity(0.7))
                .lineSpacing(4)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(18)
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

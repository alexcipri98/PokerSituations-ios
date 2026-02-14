//
//  GlossaryView.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 13/2/26.
//

import SwiftUI

struct GlossaryEntry: Identifiable {
    let id = UUID()
    let term: String
    let definition: String
}

struct GlossaryView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var searchText: String = ""
    
    private let entries: [GlossaryEntry] = [
        GlossaryEntry(term: "3-Bet", definition: "La tercera apuesta en una ronda. Primero las ciegas (1), luego el open raise (2), y la re-raise es la 3-bet."),
        GlossaryEntry(term: "All-In", definition: "Apostar todas tus fichas restantes en una sola acción."),
        GlossaryEntry(term: "Blinds", definition: "Apuestas obligatorias que ponen el Small Blind y el Big Blind antes de repartir las cartas."),
        GlossaryEntry(term: "Board", definition: "Las cartas comunitarias visibles en la mesa (flop, turn y river)."),
        GlossaryEntry(term: "BTN (Button)", definition: "La posición del dealer. La mejor posición en la mesa porque actúas último postflop."),
        GlossaryEntry(term: "C-Bet", definition: "Continuation bet. Apostar en el flop después de haber sido el agresor preflop."),
        GlossaryEntry(term: "CO (Cutoff)", definition: "La posición justo a la derecha del Button. Segunda mejor posición en la mesa."),
        GlossaryEntry(term: "Equity", definition: "El porcentaje de veces que tu mano ganará contra el rango de tu oponente si se juegan todas las cartas."),
        GlossaryEntry(term: "EV (Expected Value)", definition: "Valor esperado. Si una jugada es +EV, ganas dinero a largo plazo. Si es -EV, pierdes."),
        GlossaryEntry(term: "Fold Equity", definition: "El valor adicional que obtienes cuando tu oponente foldea ante tu apuesta o raise."),
        GlossaryEntry(term: "GTO", definition: "Game Theory Optimal. Estrategia matemáticamente equilibrada que no puede ser explotada."),
        GlossaryEntry(term: "Gutshot", definition: "Proyecto de escalera que necesita una carta específica en el medio. Tiene 4 outs."),
        GlossaryEntry(term: "ICM", definition: "Independent Chip Model. Modelo que calcula el valor real de tus fichas en torneos según la estructura de premios."),
        GlossaryEntry(term: "Implied Odds", definition: "Las odds que incluyen el dinero que esperas ganar en calles futuras si completas tu proyecto."),
        GlossaryEntry(term: "MP (Middle Position)", definition: "Posiciones intermedias en la mesa, entre UTG y el Cutoff."),
        GlossaryEntry(term: "Outs", definition: "Cartas restantes en el mazo que mejorarían tu mano a la mejor mano probable."),
        GlossaryEntry(term: "Pot Odds", definition: "La relación entre el tamaño del bote y la apuesta que debes pagar. Determina si un call es rentable."),
        GlossaryEntry(term: "Range", definition: "El conjunto de manos posibles que un jugador puede tener en una situación determinada."),
        GlossaryEntry(term: "SB (Small Blind)", definition: "La posición a la izquierda del Button. Pone la ciega pequeña obligatoria."),
        GlossaryEntry(term: "Sizing", definition: "El tamaño de una apuesta, generalmente expresado como porcentaje del bote."),
        GlossaryEntry(term: "Suited Connectors", definition: "Dos cartas consecutivas del mismo palo (ej: 7♠8♠). Buenas para hacer escaleras y colores."),
        GlossaryEntry(term: "Tight", definition: "Estilo de juego que juega pocas manos, solo las más fuertes."),
        GlossaryEntry(term: "UTG (Under the Gun)", definition: "La primera posición en actuar preflop. La peor posición porque actúas sin información."),
        GlossaryEntry(term: "Value Bet", definition: "Apuesta hecha con una mano fuerte para extraer valor de manos peores que pagarán.")
    ]
    
    private var filteredEntries: [GlossaryEntry] {
        if searchText.isEmpty { return entries }
        return entries.filter {
            $0.term.localizedCaseInsensitiveContains(searchText) ||
            $0.definition.localizedCaseInsensitiveContains(searchText)
        }
    }
    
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
                    searchBar
                    
                    ForEach(filteredEntries) { entry in
                        GlossaryCard(entry: entry)
                    }
                    
                    if filteredEntries.isEmpty {
                        Text("No se encontraron términos")
                            .font(.system(size: 14))
                            .foregroundColor(.white.opacity(0.3))
                            .frame(maxWidth: .infinity)
                            .padding(.top, 40)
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
                Text("GLOSARIO")
                    .font(.system(size: 22, weight: .black))
                    .foregroundColor(.white)
                
                Text("TÉRMINOS DE POKER")
                    .font(.system(size: 11, weight: .semibold))
                    .tracking(1.5)
                    .foregroundColor(.white.opacity(0.4))
            }
            
            Spacer()
        }
        .padding(.top, 8)
    }
    
    private var searchBar: some View {
        HStack(spacing: 10) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 14))
                .foregroundColor(.white.opacity(0.3))
            
            TextField("Buscar término...", text: $searchText)
                .font(.system(size: 15))
                .foregroundColor(.white)
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(Color.white.opacity(0.05))
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .strokeBorder(Color.white.opacity(0.08), lineWidth: 1)
                )
        )
    }
}

struct GlossaryCard: View {
    let entry: GlossaryEntry
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(entry.term)
                .font(.system(size: 15, weight: .bold))
                .foregroundColor(Color(hex: "#E74C3C"))
            
            Text(entry.definition)
                .font(.system(size: 13))
                .foregroundColor(.white.opacity(0.7))
                .lineSpacing(3)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(Color.white.opacity(0.04))
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .strokeBorder(Color.white.opacity(0.06), lineWidth: 1)
                )
        )
    }
}

//
//  StatsViewModel.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 13/2/26.
//

import Foundation
import Combine

struct PositionStatRow: Identifiable {
    let id: String
    let position: Position
    let stat: PositionStat
    let label: String
    let tier: StatTier
}

enum StatTier: String {
    case elite = "ELITE"
    case solid = "SOLID"
    case good = "GOOD"
    case average = "AVERAGE"
    case weak = "WEAK"
    
    static func from(accuracy: Int) -> StatTier {
        switch accuracy {
        case 90...100: return .elite
        case 75..<90: return .solid
        case 60..<75: return .good
        case 40..<60: return .average
        default: return .weak
        }
    }
    
    var sortOrder: Int {
        switch self {
        case .elite: return 0
        case .solid: return 1
        case .good: return 2
        case .average: return 3
        case .weak: return 4
        }
    }
}

final class StatsViewModel: ObservableObject {
    
    @Published var globalStat: PositionStat = PositionStat(results: [])
    @Published var positionStats: [PositionStatRow] = []
    @Published var coachFeedback: String = ""
    @Published var globalTier: StatTier = .average
    @Published var hasData: Bool = false
    
    private let statsManager = StatsManager.shared
    
    func refresh() {
        let global = statsManager.globalStat()
        globalStat = global
        globalTier = StatTier.from(accuracy: global.accuracyPercent)
        hasData = global.total > 0
        
        let byPosition = statsManager.statsByPosition()
        
        positionStats = Position.allCases.compactMap { position in
            guard let stat = byPosition[position], stat.total > 0 else { return nil }
            let tier = StatTier.from(accuracy: stat.accuracyPercent)
            return PositionStatRow(
                id: position.rawValue,
                position: position,
                stat: stat,
                label: position.rawValue,
                tier: tier
            )
        }
        .sorted { $0.stat.accuracyPercent > $1.stat.accuracyPercent }
        
        coachFeedback = generateCoachFeedback(byPosition: byPosition, global: global)
    }
    
    private func generateCoachFeedback(byPosition: [Position: PositionStat], global: PositionStat) -> String {
        guard global.total >= 3 else {
            return "Aún no tienes suficientes datos para un análisis detallado. ¡Sigue practicando y vuelve pronto!"
        }
        
        let sorted = byPosition
            .filter { $0.value.total >= 1 }
            .sorted { $0.value.accuracy > $1.value.accuracy }
        
        guard let best = sorted.first, let worst = sorted.last, sorted.count >= 2 else {
            return "Sigue jugando más situaciones en distintas posiciones para obtener un análisis completo."
        }
        
        var feedback = ""
        
        if best.value.accuracyPercent >= 80 {
            feedback += "Juegas muy bien desde \(best.key.rawValue) con un \(best.value.accuracyPercent)% de acierto. "
        }
        
        if worst.value.accuracyPercent < 60 && worst.key != best.key {
            feedback += "Sin embargo, necesitas mejorar en \(worst.key.rawValue) donde solo aciertas el \(worst.value.accuracyPercent)%. "
        }
        
        let blindPositions = byPosition.filter { $0.key == .SB || $0.key == .BB }
        let blindAvg = blindPositions.values.reduce(0) { $0 + $1.accuracyPercent } / max(blindPositions.count, 1)
        if blindAvg < 60 && !blindPositions.isEmpty {
            feedback += "Tu juego desde las ciegas (SB/BB) es un punto débil — trabaja en defender mejor tu rango."
        } else if blindAvg >= 80 && !blindPositions.isEmpty {
            feedback += "Tu defensa desde las ciegas es sólida, ¡sigue así!"
        }
        
        if feedback.isEmpty {
            feedback = "Tu rendimiento es equilibrado. Sigue practicando para identificar patrones más claros."
        }
        
        return feedback
    }
}

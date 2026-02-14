//
//  SituationEngine.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 6/2/26.
//

import Foundation

final class SituationProvider {

    private let localRepository = LocalSituationRepository()
    private let remoteRepository = RemoteSituationRepository()
    private let environment = AppEnvironment.shared.getEnvironment()

    private var situations: [PokerSituation] = []

    private var currentIndex: Int {
        get {
            UserDefaults.standard.integer(forKey: "currentSituationIndex")
        }
        set {
            UserDefaults.standard.set(newValue, forKey: "currentSituationIndex")
        }
    }

    /// Carga inicial:
    /// 1. Local
    /// 2. Remoto (si hay)
    /// 3. Shuffle
    func load(completion: @escaping () -> Void) {
        switch environment {
            // ───────────────
            // DEVELOPMENT
            // ───────────────
        case .development:
            situations = localRepository.loadFromBundle()
            currentIndex = 0
            completion()
            // ───────────────
            // PRODUCTION
            // ───────────────
        case .production:
            // 1️⃣ Intentar cache / bundle
            let localSituations = localRepository.loadAll()
            
            if !localSituations.isEmpty {
                situations = localSituations.shuffled()
                completion()
            }
            
            // 2️⃣ Siempre intentamos remoto
            remoteRepository.fetch { [weak self] result in
                guard let self else { return }
                
                DispatchQueue.main.async {
                    switch result {
                    case .success(let remoteSituations) where !remoteSituations.isEmpty:
                        self.situations = remoteSituations.shuffled()
                        self.localRepository.save(remoteSituations)
                        self.currentIndex = 0
                        completion()
                        
                    case .failure:
                        // Si no había nada local, aquí sí puedes mostrar empty state
                        if self.situations.isEmpty {
                            completion()
                        }
                    default:
                        break
                    }
                }
            }
        }
    }

    /// Busca una situación por su ID
    func find(byID id: String) -> PokerSituation? {
        situations.first(where: { $0.id == id })
    }

    /// Devuelve la siguiente situación
    func next() -> PokerSituation? {
        guard !situations.isEmpty else { return nil }

        if currentIndex >= situations.count {
            situations.shuffle()
            currentIndex = 0
        }

        let situation = situations[currentIndex]
        currentIndex += 1
        return situation
    }
}

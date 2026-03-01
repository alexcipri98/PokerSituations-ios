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
    private let progressStore = ProgressStore()
    private let environment = AppEnvironment.shared.getEnvironment()

    private var situations: [PokerSituation] = []
    private var unseenQueue: [PokerSituation] = []
    private var seenQueue: [PokerSituation] = []

    /// Carga inicial:
    /// 1. Local
    /// 2. Remoto (si hay)
    /// 3. Construir colas unseen/seen
    func load(completion: @escaping () -> Void) {
        switch environment {
            // ───────────────
            // DEVELOPMENT
            // ───────────────
        case .development:
            situations = localRepository.loadFromBundle()
            buildQueues()
            completion()
            // ───────────────
            // PRODUCTION
            // ───────────────
        case .production:
            // 1️⃣ Intentar cache / bundle
            let localSituations = localRepository.loadAll()
            
            if !localSituations.isEmpty {
                situations = localSituations
                buildQueues()
                completion()
            }
            
            // 2️⃣ Solo intentamos remoto si han pasado 3 días
            guard localRepository.shouldFetchRemote() else {
                return
            }
            
            remoteRepository.fetch { [weak self] result in
                guard let self else { return }
                
                DispatchQueue.main.async {
                    switch result {
                    case .success(let remoteSituations) where !remoteSituations.isEmpty:
                        self.localRepository.markRemoteFetched()
                        self.situations = remoteSituations
                        self.localRepository.save(remoteSituations)
                        self.buildQueues()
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
    
    /// Separa situaciones en unseen (no jugadas) y seen (ya jugadas), ambas shuffled
    private func buildQueues() {
        let playedIDs = Set(progressStore.load().keys)
        unseenQueue = situations.filter { !playedIDs.contains($0.id) }.shuffled()
        seenQueue = situations.filter { playedIDs.contains($0.id) }.shuffled()
    }

    /// Busca una situación por su ID
    func find(byID id: String) -> PokerSituation? {
        situations.first(where: { $0.id == id })
    }

    /// Devuelve la siguiente situación priorizando las no jugadas
    func next() -> PokerSituation? {
        guard !situations.isEmpty else { return nil }

        // 1️⃣ Priorizar situaciones no jugadas
        if !unseenQueue.isEmpty {
            return unseenQueue.removeFirst()
        }

        // 2️⃣ Si no quedan nuevas, usar las ya jugadas
        if !seenQueue.isEmpty {
            return seenQueue.removeFirst()
        }

        // 3️⃣ Ambas colas vacías → reconstruir y empezar de nuevo
        buildQueues()
        if !unseenQueue.isEmpty {
            return unseenQueue.removeFirst()
        }
        if !seenQueue.isEmpty {
            return seenQueue.removeFirst()
        }
        return nil
    }
}


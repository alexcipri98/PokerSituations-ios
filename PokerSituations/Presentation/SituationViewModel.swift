//
//  SituationViewModel.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 6/2/26.
//

import FirebaseAnalytics
import Foundation
import Combine

final class SituationViewModel: ObservableObject {

    @Published var situation: PokerSituation?
    @Published var showFeedback = false
    @Published var wasCorrect = false
    @Published var isLoading: Bool = true
    @Published var isEmpty: Bool = false
    
    var feedbackSituation: PokerSituation?
    private var nextSituation: PokerSituation?

    private let situationProvider = SituationProvider()
    private var didPresentInitialSituation = false
    private var sessionStartTime: Date?
    private var situationsCompletedCount = 0

    func loadNext() {
        if let next = nextSituation {
            situation = next
            nextSituation = nil
        } else {
            situation = situationProvider.next()
        }
        showFeedback = false
        feedbackSituation = nil
    }

    func load() {
        // Solo cargar si realmente es necesario (primera vez o vista vacía)
        guard situation == nil else { return }
        
        isLoading = true
        isEmpty = false
        didPresentInitialSituation = false
        
        // Iniciar sesión de situaciones si no está iniciada
        if sessionStartTime == nil {
            sessionStartTime = Date()
            situationsCompletedCount = 0
        }

        situationProvider.load { [weak self] in
            guard let self else { return }

            DispatchQueue.main.async {
                // ⛔️ Evitar doble presentación
                guard !self.didPresentInitialSituation else { return }
                self.didPresentInitialSituation = true

                self.isLoading = false
                self.loadNext()

                if self.situation == nil {
                    self.isEmpty = true
                }
            }
        }
    }

    func submit(action: ActionType) {
        guard let situation else { return }

        let correct = action == situation.correctAction.type
        wasCorrect = correct
        
        // Incrementar contador de situaciones completadas
        situationsCompletedCount += 1

        ProgressStore().recordResult(
            situationID: situation.id,
            isCorrect: correct
        )

        StatsManager.shared.record(
            situation: situation,
            selectedAction: action,
            isCorrect: correct
        )

        Analytics.logEvent("situation_completed", parameters: ["situationId": situation.id,
                                                               "correct": wasCorrect,
                                                               "actionSelected": action.rawValue])
        
        // Guardar situación actual para feedback
        feedbackSituation = situation
        
        // Pre-cargar siguiente situación en background
        nextSituation = situationProvider.next()
        
        // Evitar modificar estado durante view update
        DispatchQueue.main.async {
            self.showFeedback = true
        }
    }
    
    // MARK: - Session Tracking
    
    func endSession() {
        guard let startTime = sessionStartTime else { return }
        
        let sessionDuration = Date().timeIntervalSince(startTime)
        
        Analytics.logEvent("situations_session_completed", parameters: [
            "session_duration_seconds": Int(sessionDuration),
            "situations_completed": situationsCompletedCount,
            "avg_time_per_situation": situationsCompletedCount > 0 ? Int(sessionDuration / Double(situationsCompletedCount)) : 0
        ])
        
        // Resetear variables de sesión
        sessionStartTime = nil
        situationsCompletedCount = 0
    }
    
    deinit {
        // Trackear automáticamente cuando se destruye el ViewModel
        endSession()
    }
}

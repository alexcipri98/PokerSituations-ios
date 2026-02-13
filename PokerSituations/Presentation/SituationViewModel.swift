//
//  SituationViewModel.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 6/2/26.
//

import Foundation
import Combine

final class SituationViewModel: ObservableObject {

    @Published var situation: PokerSituation?
    @Published var showFeedback = false
    @Published var wasCorrect = false
    @Published var isLoading: Bool = true
    @Published var isEmpty: Bool = false

    private let situationProvider = SituationProvider()
    private var didPresentInitialSituation = false

    func loadNext() {
        situation = situationProvider.next()
        showFeedback = false
    }

    func load() {
        isLoading = true
        isEmpty = false
        didPresentInitialSituation = false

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

        ProgressStore().recordResult(
            situationID: situation.id,
            isCorrect: correct
        )

        StatsManager.shared.record(
            situation: situation,
            selectedAction: action,
            isCorrect: correct
        )

        showFeedback = true
    }
}

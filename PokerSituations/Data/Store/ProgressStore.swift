//
//  ProgressStore.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 6/2/26.
//

import Foundation

final class ProgressStore {

    private let key = "situation_progress"

    func load() -> [String: SituationProgress] {
        guard
            let data = UserDefaults.standard.data(forKey: key),
            let progress = try? JSONDecoder().decode([String: SituationProgress].self, from: data)
        else {
            return [:]
        }
        return progress
    }

    func save(_ progress: [String: SituationProgress]) {
        let data = try? JSONEncoder().encode(progress)
        UserDefaults.standard.set(data, forKey: key)
    }

    func recordResult(situationID: String, isCorrect: Bool) {
        var progress = load()
        var entry = progress[situationID] ?? SituationProgress(
            situationID: situationID,
            attempts: 0,
            correct: 0
        )

        entry.attempts += 1
        if isCorrect {
            entry.correct += 1
        }

        progress[situationID] = entry
        save(progress)
    }
}

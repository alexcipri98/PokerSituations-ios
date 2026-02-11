//
//  RemoteSituationRepository.swift
//  PokerSituations
//
//  Created by Alex Ciprian Lopez on 7/2/26.
//

import Foundation

enum RemoteSituationError: Error {
    case invalidURL
    case requestFailed
    case decodingFailed
}

final class RemoteSituationRepository {

    /// URL pública de Firebase Storage donde estará situations.json
    /// (la pondremos cuando creemos el proyecto)
    private let remoteURLString = "https://firebasestorage.googleapis.com/v0/b/pokersituations.firebasestorage.app/o/situations.json?alt=media&token=292d62f5-6ad1-4af2-bfc3-cb4840dc457e"

    func fetch(completion: @escaping (Result<[PokerSituation], Error>) -> Void) {

        guard let url = URL(string: remoteURLString) else {
            completion(.failure(RemoteSituationError.invalidURL))
            return
        }

        let request = URLRequest(
            url: url,
            cachePolicy: .reloadIgnoringLocalCacheData,
            timeoutInterval: 15
        )

        URLSession.shared.dataTask(with: request) { data, response, error in

            if let error = error {
                completion(.failure(error))
                return
            }

            guard let data = data else {
                completion(.failure(RemoteSituationError.requestFailed))
                return
            }

            guard let situations = try? JSONDecoder().decode([PokerSituation].self, from: data) else {
                completion(.failure(RemoteSituationError.decodingFailed))
                return
            }

            completion(.success(situations))
        }
        .resume()
    }
}

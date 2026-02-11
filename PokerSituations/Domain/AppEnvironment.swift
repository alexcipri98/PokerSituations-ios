//
//  AppEnvironment.swift
//  PokerSituations
//
//  Created by Alex Ciprian lopez on 9/2/26.
//

import Foundation

class AppEnvironment {
    static let shared = AppEnvironment()
    
    private init() {}

    enum Environment: String {
        case development = "Development"
        case production = "Production"
    }

    func getEnvironment() -> Environment {
        guard
            let value = Bundle.main.infoDictionary?["AppEnvironment"] as? String,
            let env = Environment(rawValue: value) else {
            return Environment.production
        }
        return env
    }
}

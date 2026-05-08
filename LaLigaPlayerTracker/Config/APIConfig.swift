//
//  APIConfig.swift
//  LaLigaPlayerTracker
//
//  Created by Codex on 2026-05-07.
//

import Foundation

enum APIConfig {
    static var footballAPIKey: String? {
        guard let value = Bundle.main.object(forInfoDictionaryKey: "APIFootballKey") as? String else {
            return nil
        }

        let trimmedValue = value.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedValue.isEmpty else {
            return nil
        }

        return trimmedValue
    }
}

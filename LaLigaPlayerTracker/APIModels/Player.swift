//
//  Player.swift
//  LaLigaPlayerTracker
//
//  Created by Mohamed Muslemani on 2025-10-08.
//

import Foundation

struct PlayerStats: Codable {
    let response: [PlayerStat]
}

struct PlayerStat: Codable {
    static var examplePlayerStat = PlayerStat(
        player: Player(
            id: 1,
            name: "Mohamed Muslemani",
            firstname: "Mohamed",
            lastname: "Muslemani",
            age: 25,
            nationality: nil,
            height: nil,
            weight: nil,
            injured: false,
            photo: nil
        ),
        statistics: []
    )
    let player: Player
    let statistics: [Statistics]
}

// Specific Data from API by json key
struct Player: Codable, Identifiable, Hashable {
    let id: Int
    let name: String?
    let firstname: String?
    let lastname: String?
    let age: Int?
    let nationality: String?
    let height: String?
    let weight: String?
    let injured: Bool?
    let photo: String?
}

struct Statistics: Codable {
    let team: Team
    let games: Game
    let shots: Shot
    let goals: Goal
    let passes: Pass
    let tackles: Tackle
    let duels: Duel
    let dribbles: Dribble
    let fouls: Foul
    let cards: Card
    let penalty: Penalty
}

struct Game: Codable {
    let appearances: Int?
    let lineups: Int?
    let minutes: Int?
    let number: Int?
    let position: String?
    let rating: String?
    let captain: Bool?
}

struct Shot: Codable {
    let total: Int?
    let on: Int?
}

struct Goal: Codable {
    let total: Int?
    let conceded: Int?
    let assists: Int?
    let saves: Int?
}

struct Pass: Codable {
    let total: Int?
    let key: Int?
    let accuracy: Int?
}

struct Tackle: Codable {
    let total: Int?
    let blocks: Int?
    let interceptions: Int?
}

struct Duel: Codable {
    let total: Int?
    let won: Int?
}

struct Dribble: Codable {
    let attempts: Int?
    let success: Int?
    let past: Int?
}

struct Foul: Codable {
    let drawn: Int?
    let committed: Int?
}

struct Card: Codable {
    let yellow: Int?
    let yellowred: Int?
    let red: Int?
}

struct Penalty: Codable {
    let won: Int?
    let commited: Int?
    let scored: Int?
    let missed: Int?
    let saved: Int?
}

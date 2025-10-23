//
//  Squad.swift
//  LaLigaPlayerTracker
//
//  Created by Mohamed Muslemani on 2025-10-23.
//

import Foundation

struct SquadResponse: Codable {
    var response: [Squad]
}

struct Squad: Codable {
    static var exampleSquad: Squad = .init(players: [.exampleSquadPlayer])
    var players: [PlayerSquad]
}

struct PlayerSquad: Codable, Identifiable, Hashable {
    static var exampleSquadPlayer = PlayerSquad(id: 1, name: "Mohamed Muslemani", age: 25, number: 10, position: "Forward", photo: "")
    var id: Int?
    var name: String?
    var age: Int?
    var number: Int?
    var position: String?
    var photo: String?
}

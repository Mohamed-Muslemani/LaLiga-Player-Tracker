//
//  Team.swift
//  LaLigaPlayerTracker
//
//  Created by Mohamed Muslemani on 2025-10-09.
//

import Foundation

struct StandingsResponse: Codable {
    static var exampleStandingsResponse = StandingsResponse(response: [Leagues.exampleLeagues])
    let response: [Leagues]
}

struct Leagues: Codable {
    static var exampleLeagues = Leagues(league: League.exampleLeague)
    
    let league: League
}

struct League: Codable {
    static var exampleLeague = League(
        id: 1,
        name: "La Liga Santander",
        logo: "https://media.api-football.com/teams/1.png",
        season: 2022,
        standings: [[Standings.exampleStandings]]
    )
    let id: Int
    let name: String
    let logo: String
    let season: Int
    let standings: [[Standings]]
}

struct Standings: Codable, Identifiable {
    static var exampleStandings = Standings(
        id: 1,
        team: Team.exampleTeam,
        points: 100,
        goalsDiff: 100,
        all: .init(played: 10, win: 10, draw: 0, lose: 0, goals: .init(theirs: 100, against: 100)))
    let id: Int
    let team: Team
    let points: Int
    let goalsDiff: Int
    let all: GamesPlayed
    
    enum CodingKeys: String, CodingKey {
        case id = "rank"
        case team
        case points
        case goalsDiff
        case all
    }
}

struct Team: Codable, Identifiable, Hashable{
    static var exampleTeam = Team(id: 1, name: "Real Madrid CF", logo: "https://media.api-sports.io/football/teams/541.png")
    let id: Int
    let name: String
    let logo: String
}

struct GamesPlayed: Codable {
    let played: Int
    let win: Int
    let draw: Int
    let lose: Int
    let goals: Goals
}

struct Goals: Codable {
    let theirs: Int
    let against: Int
    
    enum CodingKeys: String, CodingKey {
        case theirs = "for"
        case against
    }
}

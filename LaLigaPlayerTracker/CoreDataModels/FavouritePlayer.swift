//
//  FavouritePlayer.swift
//  LaLigaPlayerTracker
//
//  Created by Mohamed Muslemani on 2025-11-04.
//


import Foundation
import SwiftData

@Model class FavouritePlayer {
    static let exampleFavouritePlayer: FavouritePlayer = FavouritePlayer(
        name: "Mohamed", age: 25, team: "FC Barcelona", nationality: "Canada", height: "6ft", weight: "240lbs", injured: false, photo: "", goals: 2, assists: 4, position: "Defender"
    )
    
    @Attribute(.unique) var name: String
    var age: Int
    var team: String
    var nationality: String
    var height: String
    var weight: String
    var injured: Bool
    var photo: String
    var goals: Int
    var assists: Int
    var position: String
    var notes: String
    
    init(name: String, age: Int, team: String, nationality: String, height: String, weight: String, injured: Bool, photo: String, goals: Int, assists: Int, position: String, notes: String = "") {
        self.name = name
        self.age = age
        self.team = team
        self.nationality = nationality
        self.height = height
        self.weight = weight
        self.injured = injured
        self.photo = photo
        self.goals = goals
        self.assists = assists
        self.position = position
        self.notes = notes
    }
    
    
}

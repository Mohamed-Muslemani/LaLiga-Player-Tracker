//
//  FavouritePlayerDetailView.swift
//  LaLigaPlayerTracker
//
//  Created by Mohamed Muslemani on 2025-11-07.
//

import SwiftUI

struct FavouritePlayerDetailView: View {
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    
    @Bindable var favouritePlayer: FavouritePlayer
    
    var body: some View {
        ScrollView {
            VStack {
                ImageView(path: favouritePlayer.photo)
                Text(favouritePlayer.name)
                Text("Ntionality: \(favouritePlayer.nationality)")
                Text("\(favouritePlayer.age) years old")
                Text("Team: \(favouritePlayer.team)")
                Text("Height: \(favouritePlayer.height) Weight: \(favouritePlayer.weight)")
                Text("Injury Status: \(favouritePlayer.injured ? "Injured" : "Available")")
                Text("Goals: \(favouritePlayer.goals) Assists: \(favouritePlayer.assists)")
                Text("Position: \(favouritePlayer.position)")
                Section("Player Notes") {
                    TextField("Notes", text: $favouritePlayer.notes)
                }
                Button("Edit") {
                    if context.hasChanges {
                        try? context.save()
                    }
                    dismiss()
                }
            } .padding()
        }
    }
}

#Preview {
    FavouritePlayerDetailView(favouritePlayer: FavouritePlayer.exampleFavouritePlayer)
}

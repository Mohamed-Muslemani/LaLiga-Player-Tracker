//
//  FavouritePlayerView.swift
//  LaLigaPlayerTracker
//
//  Created by Mohamed Muslemani on 2025-11-05.
//

import SwiftData
import SwiftUI

struct FavouritePlayerView: View {
    
    @Environment(\.modelContext) private var context
    @Environment(\.dismiss) private var dismiss
    
    @Query var favPlayers: [FavouritePlayer]
    
    var gridColumns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: gridColumns) {
                    ForEach(favPlayers, id: \.name) { player in
                        NavigationLink(value: player) {
                            VStack {
                                ImageView(path: player.photo)
                                VStack {
                                    Text(player.name)
                                    Text(player.position)
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("Favourite Players")
            
        }
    }
}

#Preview {
    FavouritePlayerView()
}

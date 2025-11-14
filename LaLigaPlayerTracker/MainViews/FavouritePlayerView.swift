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
    
    @State private var deleteAlertIsShowing: Bool = false
    @State private var favouritePlayerToDelete: FavouritePlayer?
    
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
                            VStack(spacing: 8) {

                                ImageView(path: player.photo)
                                    .frame(width: 70, height: 70)
                                    .clipShape(Circle())
                                    .shadow(radius: 4)

                                Text(player.name)
                                    .font(.headline)

                                Text(player.position)
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(.thinMaterial)
                            .cornerRadius(16)
                            .shadow(radius: 2)
                            .onLongPressGesture {
                                favouritePlayerToDelete = player
                                deleteAlertIsShowing.toggle()
                            }
                        }
                        
                    }
                }
            }
            .navigationTitle("Favourite Players")
            .navigationDestination(for: FavouritePlayer.self) { player in
                FavouritePlayerDetailView(favouritePlayer: player)
            }
            .alert("Do you want to delete from favourites", isPresented: $deleteAlertIsShowing) {
                Button("Cancel", role: .cancel) { }
                Button("Delete", role: .destructive) {
                    if let player = favouritePlayerToDelete {
                        context.delete(player)
                    }
                    if context.hasChanges {
                        try? context.save()
                    }
                }
            }
        }
    }
}

#Preview {
    FavouritePlayerView()
}

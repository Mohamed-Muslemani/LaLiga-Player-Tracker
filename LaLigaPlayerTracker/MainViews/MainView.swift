//
//  MainView.swift
//  LaLigaPlayerTracker
//
//  Created by Mohamed Muslemani on 2025-11-05.
//

import SwiftData
import SwiftUI

struct MainView: View {
    @Query var favPlayers: [FavouritePlayer] = []
    var body: some View {
        //Tab View
        TabView {
            //Standings List Tab
            Tab("Standings", systemImage: "trophy") {
                ContentView()
            }
            
            //Saved Favourites Tab
            Tab("Favourites", systemImage: "heart.fill") {
            }.badge(favPlayers.count)
        }
    }
}

#Preview {
    MainView()
}

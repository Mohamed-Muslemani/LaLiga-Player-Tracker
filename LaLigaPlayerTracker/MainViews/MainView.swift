//
//  MainView.swift
//  LaLigaPlayerTracker
//
//  Created by Mohamed Muslemani on 2025-11-05.
//

import SwiftData
import SwiftUI

struct MainView: View {
    // Image by Marcus Hartmann from Pixabay for App Icon
    @Query var favPlayers: [FavouritePlayer] = []
    @AppStorage("showOnboarding") var showOnboarding: Bool = true
    
    var body: some View {
        if showOnboarding{
            TabView{
                OnboardingView(
                    onBoarding: $showOnboarding,
                    titleText: "Welcome to LaLiga Player Tracker",
                    descriptiontText: "Track and favorite your favorite LaLiga players. Choose from different options to see their stats.",
                    image: "soccerball"
                )
                OnboardingView(
                    onBoarding: $showOnboarding,
                    titleText: "Select a Team",
                    descriptiontText: "You can select a team to see their players and their stats.",
                    image: "list.bullet.rectangle"
                )
                OnboardingView(
                    onBoarding: $showOnboarding,
                    titleText: "Favorite Players",
                    descriptiontText: "Either by clicking on the heart icon or by double tapping on a player's name, you can add them to your favorites list. Also tap on the image to zoom in the photo.",
                    image: "star.fill"
                )
                OnboardingView(
                    onBoarding: $showOnboarding,
                    titleText: "Delete Players",
                    descriptiontText: "Either by clicking on the x icon or by long pressing on a player's name, you can delete them from your favorites list. Or long press on a player in the favorites list.",
                    image: "trash"
                )
                OnboardingView(
                    onBoarding: $showOnboarding,
                    titleText: "Ready?",
                    descriptiontText: "Thank you for choosing this app!",
                    image: "checkmark.seal.fill",
                    lastIndex:  true
                )
            }.tabViewStyle(.page)
                .indexViewStyle(PageIndexViewStyle(backgroundDisplayMode: .always))
        } else {
            //Tab View
            TabView {
                //Standings List Tab
                Tab("Standings", systemImage: "trophy") {
                    ContentView()
                }
                
                //Saved Favourites Tab
                Tab("Favourites", systemImage: "heart.fill") {
                    FavouritePlayerView()
                }.badge(favPlayers.count)
            }
        }
    }
}

#Preview {
    MainView()
}

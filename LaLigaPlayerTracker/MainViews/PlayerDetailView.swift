//
//  PlayerDetailView.swift
//  LaLigaPlayerTracker
//
//  Created by Mohamed Muslemani on 2025-10-23.
//

import SwiftData
import SwiftUI

struct PlayerDetailView: View {
    @Environment(\.modelContext) private var context

    var player: PlayerSquad
    
    @Query var favourites: [FavouritePlayer]
    
    private var isFavorite: Bool { favourites.contains(where: { $0.name == player.name }) }
    
    @State private var playerStats: [PlayerStat] = [PlayerStat.examplePlayerStat]
    @State private var realPlayer: Player? = nil
    @State private var stats: Statistics? = nil
    @State private var alertIsShowing: Bool = false
    @State private var deleteAlertIsShowing: Bool = false
    @State private var isImageZoomed: Bool = false
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                if let player = playerStats.first?.player {
                    VStack(spacing: 12) {
                        ImageView(path: player.photo ?? "")
                            .frame(width: 120, height: 120)
                            .clipShape(Circle())
                            .shadow(radius: 6)
                            .padding(.top)
                            .scaleEffect(isImageZoomed ? 1.1 : 1.0)
                            .animation(.spring(), value: isImageZoomed)
                            .onTapGesture {
                                isImageZoomed.toggle()
                            }
                            
                        
                        Text(player.name ?? "No Name")
                            .font(.title2)
                            .bold()
                        
                        Text(player.nationality ?? "No Nationality")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(.ultraThinMaterial)
                    .cornerRadius(16)
                    .padding(.horizontal)
                } else {
                    Text("No Player Data!")
                }
                
                if let statsArray = playerStats.first?.statistics {
                    if let stats = statsArray.first {
                        VStack(alignment: .leading, spacing: 10) {
                            Text("Player Role")
                                .font(.title3)
                                .bold()

                            HStack {
                                Label(stats.games.position ?? "Unknown", systemImage: "soccerball")
                                Spacer()
                                if stats.games.captain == true {
                                    Label("Captain", systemImage: "star.fill")
                                        .foregroundStyle(.yellow)
                                }
                            }
                        }
                        .padding()
                        .background(.thinMaterial)
                        .cornerRadius(16)
                        .padding(.horizontal)

                        VStack(alignment: .leading, spacing: 12) {
                            Text("Performance")
                                .font(.title3)
                                .bold()

                             HStack {
                                 StatBoxView(title: "Goals", value: stats.goals.total ?? 0, icon: "target")
                                 StatBoxView(title: "Assists", value: stats.goals.assists ?? 0, icon: "arrowshape.turn.up.right")
                                 StatBoxView(title: "Apps", value: stats.games.appearances ?? 0, icon: "figure.walk")
                             }
                        }
                        .padding()
                        .background(.thinMaterial)
                        .cornerRadius(16)
                        .padding(.horizontal)
                    } else {
                        Text("No Stat Data!")
                    }
                } else {
                    Text("No Stats Data!")
                }
            }
        }
        .onAppear(){
            fetchData()
        }
        .onTapGesture(count: 2) {
            handleFavoriteTap()
        }
        .onLongPressGesture {
            deleteAlertIsShowing.toggle()
        }
         .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Favorite Player", systemImage: isFavorite ? "heart.fill" : "heart") {
                    if(isFavorite) {
                        deleteAlertIsShowing.toggle()
                    } else {
                        let favouritePlayer = FavouritePlayer(
                            name: realPlayer?.name ?? "No Name",
                            age: realPlayer?.age ?? 0,
                            team: stats?.team.name ?? "No Team",
                            nationality: realPlayer?.nationality ?? "No Nationality",
                            height: realPlayer?.height ?? "No Height",
                            weight: realPlayer?.weight ?? "No Weight",
                            injured: realPlayer?.injured ?? false,
                            photo: realPlayer?.photo ?? "",
                            goals: stats?.goals.total ?? 0,
                            assists: stats?.goals.assists ?? 0,
                            position: stats?.games.position ?? "No position"
                        )
                        context.insert(favouritePlayer)
                    }
                }
            }
        }
        .alert("Player already in favourites", isPresented: $alertIsShowing) {
            Button("OK", role: .cancel) { }
        }
        .alert("Do you want to delete from favourites", isPresented: $deleteAlertIsShowing) {
            Button("Cancel", role: .cancel) { }
            Button("Delete", role: .destructive) {
                if let favouritePlayerToDelete = favourites.first(where: { $0.name == realPlayer?.name ?? "No Name" }) {
                    context.delete(favouritePlayerToDelete)
                }
                if context.hasChanges {
                    try? context.save()
                }
            }
        }
    }

     // MARK: - Favourite Handling
    private func handleFavoriteTap() {
        if isFavorite {
            alertIsShowing = true
        } else {
            let favouritePlayer = FavouritePlayer(
                name: realPlayer?.name ?? "No Name",
                age: realPlayer?.age ?? 0,
                team: stats?.team.name ?? "No Team",
                nationality: realPlayer?.nationality ?? "No Nationality",
                height: realPlayer?.height ?? "No Height",
                weight: realPlayer?.weight ?? "No Weight",
                injured: realPlayer?.injured ?? false,
                photo: realPlayer?.photo ?? "",
                goals: stats?.goals.total ?? 0,
                assists: stats?.goals.assists ?? 0,
                position: stats?.games.position ?? "No position"
            )
            context.insert(favouritePlayer)
        }
    }
    
    //MARK: Fetch Data
    func fetchData() {
        Task {
            guard let apiKey = APIConfig.footballAPIKey else {
                print("Missing API_FOOTBALL_KEY. Add it to Secrets.xcconfig.")
                return
            }

            // Url to get results
            let urlString = "https://v3.football.api-sports.io/players?id=\(player.id)&league=140&season=2022"
            
            // Check if URL
            guard let url = URL(string: urlString) else{ return }
            
            var request = URLRequest(url: url)
            request.addValue(apiKey, forHTTPHeaderField: "x-apisports-key")
            
            do {
                // Fetch data from URL
                let (data, _) = try await URLSession.shared.data(for: request)
                
                let decoder = JSONDecoder()
                
                // Decode Data
                let fetchResults = try decoder.decode(PlayerStats.self, from: data)
                playerStats = fetchResults.response
                
                if (playerStats.first?.player != nil) {
                    realPlayer = playerStats.first?.player
                }
                if(playerStats.first?.statistics.first != nil){
                    stats = playerStats.first?.statistics.first
                }
                
            } catch DecodingError.valueNotFound(let type, let contect){
                print("The value was not found - \(type). \(contect.debugDescription)")
            } catch DecodingError.typeMismatch(let type, let context){
                print("The type does not match - \(type). \(context.debugDescription)")
            } catch DecodingError.keyNotFound(let key, let context){
                print("There is no key - \(key). \(context.debugDescription)")
            } catch {
                print("there was an error - \(error.localizedDescription)")
            }
        }
    }
}

#Preview {
    NavigationStack {
        PlayerDetailView(player: PlayerSquad.exampleSquadPlayer)
    }
}

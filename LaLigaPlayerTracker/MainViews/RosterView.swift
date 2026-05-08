//
//  RosterView.swift
//  LaLigaPlayerTracker
//
//  Created by Mohamed Muslemani on 2025-10-22.
//

import SwiftUI

struct RosterView: View {
    var team: Team
    @State var squad: [Squad] = [Squad.exampleSquad]
    
    var body: some View {
        List {
            if let currentSquad = squad.first {
                ForEach(currentSquad.players) { player in
                    NavigationLink(destination: PlayerDetailView(player: player)) {
                        Text(player.name ?? "No Name")
                    }
                }
            } else {
                Text("No players available.")
            }
        }
        .navigationTitle(Text("\(team.name)"))
        .onAppear(perform: fetchData)
    }
    
    func fetchData() {
        Task {
            guard let apiKey = APIConfig.footballAPIKey else {
                print("Missing API_FOOTBALL_KEY. Add it to Secrets.xcconfig.")
                return
            }

            // Url to get results
            let urlString = "https://v3.football.api-sports.io/players/squads?team=\(team.id)"
            
            // Check if URL
            guard let url = URL(string: urlString) else{ return }
            
            var request = URLRequest(url: url)
            request.addValue(apiKey, forHTTPHeaderField: "x-apisports-key")
            
            do {
                // Fetch data from URL
                let (data, _) = try await URLSession.shared.data(for: request)
                
                let decoder = JSONDecoder()
                
                // Decode Data
                let fetchResults = try decoder.decode(SquadResponse.self, from: data)
                squad = fetchResults.response
                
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
        RosterView(team: Team.exampleTeam)
    }
}

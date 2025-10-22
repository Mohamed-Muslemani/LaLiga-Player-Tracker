//
//  RosterView.swift
//  LaLigaPlayerTracker
//
//  Created by Mohamed Muslemani on 2025-10-22.
//

import SwiftUI

struct RosterView: View {
    var team: Team
    @State private var playersStats: [PlayerStat] = []
    var body: some View {
        List {
            ForEach(playersStats, id: \.player.id) { playerStat in
                if(playerStat.statistics[0].team.id == team.id){
                    Text(playerStat.player.name ?? "No name")
                }
            }
        }
//        }.onAppear(perform: fetchData)
    }
    
    func fetchData() {
        Task {
            // Url to get results
            let urlString = "https://v3.football.api-sports.io/players?league=140&season=2022"
            
            // Check if URL
            guard let url = URL(string: urlString) else{ return }
            
            var request = URLRequest(url: url)
            request.addValue( "eb5ffd2b570013d9de8711c3fc98053f", forHTTPHeaderField: "x-apisports-key")
            
            do {
                // Fetch data from URL
                let (data, _) = try await URLSession.shared.data(for: request)
                
                let decoder = JSONDecoder()
                
                // Decode Data
                let fetchResults = try decoder.decode(PlayerStats.self, from: data)
                playersStats = fetchResults.response
                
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
    RosterView(team: Team.exampleTeam)
}

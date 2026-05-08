//
//  ContentView.swift
//  LaLigaPlayerTracker
//
//  Created by Mohamed Muslemani on 2025-09-17.
//

import SwiftUI

struct ContentView: View {
    
    @State var result: [Leagues] = [Leagues.exampleLeagues]
    
    // Grid Columns
     var gridColumns = [
        GridItem(.flexible(minimum: 18)),
        GridItem(.flexible(minimum: 130,), alignment: .leading),
        GridItem(.flexible(minimum: 22)),
        GridItem(.flexible(minimum: 22)),
        GridItem(.flexible(minimum: 22)),
        GridItem(.flexible(minimum: 22)),
        GridItem(.flexible(minimum: 28)),
        GridItem(.flexible(minimum: 28))
    ]
    
    var body: some View {
        NavigationStack {
            ScrollView {
//                ScrollView(.horizontal) {
                    VStack {
                        LazyVGrid(columns: gridColumns) {
                            Text("")
                            Text("Team")
                            Text("P")
                            Text("W")
                            Text("D")
                            Text("L")
                            Text("GD")
                            Text("PTS")
                        } .font(.caption)
                            .bold()
                        
                        if let league = result.first?.league,
                           let standings = league.standings.first {
                            ForEach(standings) { team in
                                
                                NavigationLink(destination: RosterView(team: team.team)) {
                                    LazyVGrid(columns: gridColumns) {
                                        Text("\(team.id)")
                                        HStack {
                                            ImageView(path: team.team.logo)
                                                .frame(width: 30, height: 30)
                                            Text(team.team.name)
                                                .lineLimit(1)
                                        }
                                        Text("\(team.all.played)")
                                        Text("\(team.all.win)")
                                        Text("\(team.all.draw)")
                                        Text("\(team.all.lose)")
                                        Text("\(team.goalsDiff)")
                                        Text("\(team.points)")
                                    }.font(.caption)
                                }
                            }
                        } else {
                            Text("No standings data available.")
                                .padding()
                        }
                    }
                    .padding(.top, 10)
//                }
                
                .navigationTitle("La Liga Standings")
                .onAppear(perform: fetchData)
            }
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
            let urlString = "https://v3.football.api-sports.io/standings?league=140&season=2022"
            
            // Check if URL
            guard let url = URL(string: urlString) else{ return }
            
            var request = URLRequest(url: url)
            request.addValue(apiKey, forHTTPHeaderField: "x-apisports-key")
            
            do {
                // Fetch data from URL
                let (data, _) = try await URLSession.shared.data(for: request)
                
                let decoder = JSONDecoder()
                
                // Decode Data
                let fetchResults = try decoder.decode(StandingsResponse.self, from: data)
                result = fetchResults.response
                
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
    ContentView()
}

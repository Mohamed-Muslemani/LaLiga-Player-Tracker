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
            VStack(spacing: 20) {
                VStack(spacing: 12) {
                    ImageView(path: favouritePlayer.photo)
                        .frame(width: 120, height: 120)
                        .clipShape(Circle())
                        .shadow(radius: 6)
                        .padding(.top)

                    Text(favouritePlayer.name)
                        .font(.title2)
                        .bold()

                    Text(favouritePlayer.nationality)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(.ultraThinMaterial)
                .cornerRadius(16)
                .padding(.horizontal)

                // MARK: Player Info
                VStack(alignment: .leading, spacing: 10) {
                    Text("Player Information")
                        .font(.title3)
                        .bold()

                    InfoRowView(label: "Age", value: "\(favouritePlayer.age)")
                    InfoRowView(label: "Team", value: favouritePlayer.team)
                    InfoRowView(
                        label: "Position",
                        value: favouritePlayer.position
                    )
                    InfoRowView(label: "Height", value: favouritePlayer.height)
                    InfoRowView(label: "Weight", value: favouritePlayer.weight)
                    InfoRowView(
                        label: "Status",
                        value: favouritePlayer.injured ? "Injured" : "Available"
                    )
                }
                .padding()
                .background(.thinMaterial)
                .cornerRadius(16)
                .padding(.horizontal)

                // MARK: Stats
                VStack(alignment: .leading, spacing: 12) {
                    Text("Performance")
                        .font(.title3)
                        .bold()

                    HStack {
                        StatBoxView(
                            title: "Goals",
                            value: favouritePlayer.goals,
                            icon: "target"
                        )
                        StatBoxView(
                            title: "Assists",
                            value: favouritePlayer.assists,
                            icon: "arrowshape.turn.up.right"
                        )
                    }
                }
                .padding()
                .background(.ultraThinMaterial)
                .cornerRadius(16)
                .padding(.horizontal)
                // MARK: Notes
                VStack(alignment: .leading, spacing: 10) {
                    Text("Notes")
                        .font(.title3)
                        .bold()

                    TextField("Add notes...", text: $favouritePlayer.notes)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                }
                .padding()
                .background(.thinMaterial)
                .cornerRadius(16)
                .padding(.horizontal)

                Button("Save Changes") {
                    if context.hasChanges {
                        try? context.save()
                    }
                    dismiss()
                }
                .buttonStyle(.borderedProminent)
            }.padding()
        }
    }
}

#Preview {
    FavouritePlayerDetailView(
        favouritePlayer: FavouritePlayer.exampleFavouritePlayer
    )
}


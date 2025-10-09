//
//  ImageView.swift
//  LaLigaPlayerTracker
//
//  Created by Mohamed Muslemani on 2025-10-09.
//

import SwiftUI

struct ImageView: View {
    var path: String
    var body: some View {
        AsyncImage(url: URL(string: path)){ phase in
            if let image = phase.image {
                image
                    .resizable()
                    .scaledToFit()
                    .clipShape(.circle)
                    .frame(width: 44, height: 44)
            }else if phase.error != nil {
                Image(systemName: "questionmark.circle")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 44, height: 44)
                    .foregroundStyle(.gray)
                    
            }else {
                ProgressView()
            }
        }
    }
}

#Preview {
    ImageView(path: "")
}

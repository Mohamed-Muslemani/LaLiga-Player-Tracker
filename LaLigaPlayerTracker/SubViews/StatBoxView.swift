//
//  StatBoxView.swift
//  LaLigaPlayerTracker
//
//  Created by Mohamed Muslemani on 2025-11-14.
//

import SwiftUI

struct StatBoxView: View {
    var title: String
    var value: Int
    var icon: String

    var body: some View {
        VStack {
            Image(systemName: icon)
                .font(.title3)
                .foregroundStyle(.blue)

            Text("\(value)")
                .font(.title3.bold())

            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)

        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(.ultraThickMaterial)
        .cornerRadius(12)
    }
}

#Preview {
    StatBoxView(title: "Goal", value: 1, icon: "person.crop.circle")
}

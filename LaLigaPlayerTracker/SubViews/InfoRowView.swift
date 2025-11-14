//
//  InfoRowView.swift
//  LaLigaPlayerTracker
//
//  Created by Mohamed Muslemani on 2025-11-14.
//

import SwiftUI

struct InfoRowView: View {
    var label: String
    var value: String

    var body: some View {
        HStack {
            Text(label)
                .font(.body.bold())
            Spacer()
            Text(value)
                .foregroundStyle(.secondary)
        }
    }
}

#Preview {
    InfoRowView(label: "Age", value: "26")
}

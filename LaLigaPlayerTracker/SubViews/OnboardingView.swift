//
//  OnboardingView.swift
//  LaLigaPlayerTracker
//
//  Created by Mohamed Muslemani on 2025-11-07.
//

import SwiftUI

struct OnboardingView: View {
    
    @Binding var onBoarding: Bool
    
    var titleText: String
    var descriptiontText: String
    var image: String
    var lastIndex = false
    
    var body: some View {
        VStack(alignment:.center){
            Text(titleText)
                .font(.largeTitle)
                .bold()
                .multilineTextAlignment(.center)
            Divider()
            Text(descriptiontText)
                .multilineTextAlignment(.center)
                .font(.headline)
            Image(systemName: image)
                .font(.largeTitle)
                .padding()
            
            if lastIndex{
                Button("Let's go"){
                    onBoarding.toggle()
                }.buttonStyle(.bordered)
                    .tint(.green)
                    .foregroundStyle(.black)
            }
        }.padding()
    }
}

#Preview {
    OnboardingView(onBoarding: .constant(true), titleText: "Welcome to LaLigaPlayerTracker", descriptiontText: "This is some description", image: "point.topright.arrow.triangle.backward.to.point.bottomleft.scurvepath")
}


#Preview("last"){
    OnboardingView(onBoarding: .constant(true), titleText: "Ready?", descriptiontText: "Thank you for choosing this app!", image: "sportscourt.fill", lastIndex:  true)
}

//
//  LoadingView.swift
//  BigFishingChecklist
//
//  Created by Alex on 12.11.2025.
//


import SwiftUI

struct LoadingView: View {
    var body: some View {
        ZStack {
            Image(.loadingScreen)
                .resizable()
                .ignoresSafeArea()
            
            VStack {
                Spacer()
                
                ProgressView()
                    .colorInvert()
                    .colorMultiply(.white)
                    .shadow(color: .white, radius: 0.5)
                    .scaleEffect(2)
            }
            .padding()
        }
    }
}

#Preview {
    LoadingView()
}

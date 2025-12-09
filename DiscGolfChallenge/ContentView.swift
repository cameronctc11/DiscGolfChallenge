//
//  ContentView.swift
//  DiscGolfChallenge
//
//  Created by McKenzie, Cameron - Student on 10/23/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                Image("DiscGolf")
                    .resizable()
                    .scaledToFill()
                    .ignoresSafeArea()
                
                LinearGradient(
                    gradient: Gradient(colors: [Color.lightgrass.opacity(0.1), Color.midgrass.opacity(0.5)]),
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()
                
                VStack(spacing: 40) {
                    Spacer()
                    
                    VStack(spacing: 10) {
                        Text("DISC GOLF")
                            .font(.system(size: 44, weight: .heavy, design: .rounded))
                            .foregroundColor(.white)
                            .shadow(radius: 10)
                        
                        Text("Maps and Scoring for Disc Golf Players")
                            .font(.title3)
                            .foregroundColor(.white.opacity(0.85))
                    }
                    
                    Spacer()
                    
                    NavigationLink(destination: OptionsScreen()) {
                        Text("Get Started")
                            .font(.title2.bold())
                            .frame(width: 220, height: 55)
                            .background(
                                LinearGradient(
                                    gradient: Gradient(colors: [Color.lightgrass, Color.midgrass]),
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .foregroundColor(.white)
                            .cornerRadius(30)
                            .shadow(color: .black.opacity(0.3), radius: 8, x: 0, y: 4)
                    }
                    .padding(.bottom, 80)
                }
                .padding()
            }
        }
    }
}

#Preview {
    ContentView()
}

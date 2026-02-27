//
//  MusicPlayerView.swift
//  0706012410005_Week3_Lab
//
//  Created by Bryan Fernando Dinata on 27/02/26.
//

import SwiftUI

struct MusicPlayerView: View {
    @State private var songProgress: Double = 0.3
    @State private var volume: Double = 0.7
    
    var body: some View {
        ZStack {
            Color(red: 0.4, green: 0.2, blue: 0.05).ignoresSafeArea()
            
            VStack(spacing: 35) {
                // Album Art Placeholder
                RoundedRectangle(cornerRadius: 15)
                    .fill(Color.orange.opacity(0.8))
                    .frame(width: 250, height: 250)
                    .overlay(Text("MRCY").font(.largeTitle).bold().foregroundColor(.black))
                    .padding(.top, 40)
                
                VStack(spacing: 5) {
                    Text("R.L.M").font(.title2).bold().foregroundColor(.white)
                    Text("MRCY").foregroundColor(.white.opacity(0.7))
                }
                
                // Song Progress
                VStack(spacing: 5) {
                    Slider(value: $songProgress).accentColor(.white)
                    HStack {
                        Text("0:53").font(.caption2).foregroundColor(.white.opacity(0.7))
                        Spacer()
                        Text("-2:08").font(.caption2).foregroundColor(.white.opacity(0.7))
                    }
                }
                .padding(.horizontal, 30)
                
                // Controls
                HStack(spacing: 40) {
                    Image(systemName: "backward.fill").font(.title).foregroundColor(.white)
                    Image(systemName: "pause.fill").font(.largeTitle).foregroundColor(.white)
                    Image(systemName: "forward.fill").font(.title).foregroundColor(.white)
                }
                
                // Volume
                HStack {
                    Image(systemName: "speaker.fill").foregroundColor(.white)
                    Slider(value: $volume).accentColor(.white)
                    Image(systemName: "speaker.wave.3.fill").foregroundColor(.white)
                }
                .padding(.horizontal, 30)
                
                Spacer()
                
                // Bottom Menu
                HStack(spacing: 80) {
                    Image(systemName: "message").foregroundColor(.white.opacity(0.6))
                    Image(systemName: "airplayaudio").foregroundColor(.white)
                    Image(systemName: "list.bullet").foregroundColor(.white.opacity(0.6))
                }
                .padding(.bottom, 20)
            }
        }
    }
}

#Preview {
    MusicPlayerView()
}

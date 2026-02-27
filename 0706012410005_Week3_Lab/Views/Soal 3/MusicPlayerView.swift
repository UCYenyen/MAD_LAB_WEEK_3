//
//  MusicPlayerView.swift
//  0706012410005_Week3_Lab
//
//  Created by Bryan Fernando Dinata on 27/02/26.
//

import SwiftUI

struct MusicPlayerView: View {
    let playlist: [Song] = [
        Song(title: "R.L.M", artist: "MRCY", coverName: "mrcy-cover", duration: 181),
        Song(title: "R.L.M", artist: "MRCY", coverName: "mrcy-cover", duration: 181),
    ]
    
    @State private var currentIndex: Int = 0
    @State private var currentTime: Double = 53.0
    @State private var volume: Double = 0.7
    @State private var isPlaying: Bool = true
    
    func formatTime(_ time: Double) -> String {
        let minutes = Int(time) / 60
        let seconds = Int(time) % 60
        return String(format: "%d:%02d", minutes, seconds)
    }
    
    var body: some View {
        ZStack {
            Color(red: 0.4, green: 0.2, blue: 0.05).ignoresSafeArea()
            
            VStack(spacing: 35) {
                Image(playlist[currentIndex].coverName)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 250, height: 250)
                    .cornerRadius(15)
                    .padding(.top, 40)
                
                VStack(spacing: 5) {
                    Text(playlist[currentIndex].title).font(.title2).bold().foregroundColor(.white)
                    Text(playlist[currentIndex].artist).foregroundColor(.white.opacity(0.7))
                }
                
                VStack(spacing: 5) {
                    Slider(value: $currentTime, in: 0...playlist[currentIndex].duration)
                        .accentColor(.white)
                    
                    HStack {
                        Text(formatTime(currentTime))
                            .font(.caption2)
                            .foregroundColor(.white.opacity(0.7))
                        
                        Spacer()
                        
                        Text("-" + formatTime(playlist[currentIndex].duration - currentTime))
                            .font(.caption2)
                            .foregroundColor(.white.opacity(0.7))
                    }
                }
                .padding(.horizontal, 30)
                
                HStack(spacing: 40) {
                    Button(action: {
                        currentIndex = (currentIndex - 1 + playlist.count) % playlist.count
                        currentTime = 0
                        isPlaying = true
                    }) {
                        Image(systemName: "backward.fill").font(.title).foregroundColor(.black)
                    }
                    
                    Button(action: {
                        isPlaying.toggle()
                    }) {
                        Image(systemName: isPlaying ? "pause.fill" : "play.fill")
                            .font(.largeTitle)
                            .foregroundColor(.white)
                    }
                    
                    Button(action: {
                        currentIndex = (currentIndex + 1) % playlist.count
                        currentTime = 0
                        isPlaying = true
                    }) {
                        Image(systemName: "forward.fill").font(.title).foregroundColor(.white)
                    }
                }
                
                HStack {
                    Image(systemName: "speaker.fill").foregroundColor(.white)
                    Slider(value: $volume).accentColor(.white)
                    Image(systemName: "speaker.wave.3.fill").foregroundColor(.white)
                }
                .padding(.horizontal, 30)
                
                Spacer()
                
                HStack(spacing: 80) {
                    Image(systemName: "message").font(.system(size: 24)).foregroundColor(.white.opacity(0.6))
                    Image(systemName: "airplayaudio").font(.system(size: 24)).foregroundColor(.white)
                    Image(systemName: "list.bullet").font(.system(size: 24)).foregroundColor(.white.opacity(0.6))
                }
                .padding(.bottom, 20)
            }
        }
    }
}

#Preview {
    MusicPlayerView()
}

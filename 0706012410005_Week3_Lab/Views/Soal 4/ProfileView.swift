//
//  ProfileView.swift
//  0706012410005_Week3_Lab
//
//  Created by Bryan Fernando Dinata on 27/02/26.
//

import SwiftUI

import SwiftUI
import SwiftUI

struct ProfileView: View {
    var body: some View {
        ZStack {
            Color.gray.ignoresSafeArea()
            Image("vp-background-soal-4")
                .resizable()
                .ignoresSafeArea()
                .opacity(0.6)
            
            VStack {
                Spacer()
                
                VStack(alignment: .leading, spacing: 15) {
                    HStack {
                        Text("Natasha Romanoff").font(.title).bold().foregroundColor(.white)
                        Image(systemName: "checkmark.seal.fill").foregroundColor(.blue)
                    }
                    
                    Text("I'm a Brand Designer who focuses on clarity & emotional connection.")
                        .foregroundColor(.white.opacity(0.8))
                        .font(.subheadline)
                    
                    HStack {
                        VStack(alignment: .leading) {
                            HStack(spacing: 4) {
                                Image(systemName: "star.fill").foregroundColor(.orange).font(.caption)
                                Text("4.8").bold().foregroundColor(.white)
                            }
                            Text("Rating").foregroundColor(.gray).font(.caption)
                        }
                        
                        Spacer()
                        
                        VStack(alignment: .leading) {
                            Text("$45k+").bold().foregroundColor(.white)
                            Text("Earned").foregroundColor(.gray).font(.caption)
                        }
                        
                        Spacer()
                        
                        VStack(alignment: .leading) {
                            Text("$50/hr").bold().foregroundColor(.white)
                            Text("Rate").foregroundColor(.gray).font(.caption)
                        }
                    }
                    .padding(.vertical, 10)
                    
                    HStack(spacing: 15) {
                        Button(action: {}) {
                            HStack {
                                Image(systemName: "envelope")
                                Text("Get In Touch")
                            }
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.white)
                            .foregroundColor(.black)
                            .cornerRadius(35)
                        }
                        
                        Button(action: {}) {
                            Image(systemName: "bookmark")
                                .font(.title3)
                                .frame(width: 60, height: 60)
                                .background(Color.white.opacity(0.2))
                                .foregroundColor(.white)
                                .clipShape(Circle())
                        }
                    }
                }
                .padding(25)
                .background(
                    LinearGradient(
                        gradient: Gradient(colors: [Color.clear, Color.black.opacity(0.9)]),
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
            }
            .ignoresSafeArea(edges: .bottom)
        }
    }
}

#Preview {
    ProfileView()
}

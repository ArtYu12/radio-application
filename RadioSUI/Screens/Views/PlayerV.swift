//
//  EfirV.swift
//  RadioSUI
//
//  Created by Матвей on 12.11.2025.
//

import SwiftUI

struct PlayerView: View {
    @Environment(\.dismiss) var dismiss
    @StateObject var radioPlayer = RadioPlayer.instance
    @StateObject var fetcher = RadioFetcher.shared
    
    var body: some View {
        VStack(spacing: 20) {
            HStack {
                Button("Close") {
                    dismiss()
                }
                Spacer()
            }
            .padding(.top, 40)
            .padding(.horizontal)
            
            if let efir = radioPlayer.efir {
                AsyncImage(url: efir.imageUrl)
                    .scaledToFit()
                    .frame(width: UIScreen.main.bounds.size.width - 45, height: UIScreen.main.bounds.size.width - 45)
                    .cornerRadius(10)
                    .shadow(radius: 5)
                
                Text(efir.name)
                    .font(.title2)
                    .padding()
                
                Text(radioPlayer.isPlaying ? "Now Playing" : "Paused")
                    .foregroundColor(radioPlayer.isPlaying ? .green : .gray)
                
                HStack(spacing: 40) {
                    Button(action: {
                        radioPlayer.playPrevious(in: fetcher.efirs)
                    }) {
                        Image(systemName: "backward.fill")
                            .font(.title)
                    }
                    
                    Button(action: {
                        if radioPlayer.isPlaying {
                            radioPlayer.stop()
                        } else {
                            radioPlayer.play(efir)
                        }
                    }) {
                        Image(systemName: radioPlayer.isPlaying ? "pause.circle.fill" : "play.circle.fill")
                            .font(.system(size: 50))
                    }
                    
                    Button(action: {
                        radioPlayer.playNext(in: fetcher.efirs)
                    }) {
                        Image(systemName: "forward.fill")
                            .font(.title)
                    }
                }
                .padding()
                
                ButtonHeartV(efir: efir, fetcher: fetcher).padding()
            }
            
            Spacer()
        }
    }
}

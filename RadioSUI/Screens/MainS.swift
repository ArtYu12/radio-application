//
//  ContentView.swift
//  RadioSUI
//  Created by brfsu on 24.04.2024.
//
import SwiftUI

struct MainS: View {
    @ObservedObject var fetcher = RadioFetcher()
    @StateObject var radioPlayer = RadioPlayer.instance
    
    var body: some View {
        if fetcher.isLoading {
            ProgressView()
                .progressViewStyle(.circular)
        } else {
            TabView {
                List(fetcher.efirs) { efir in
                    EfirV(efir: efir)
                        .listRowSeparator(.hidden)
                        .cornerRadius(10)
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(efir.randomColor, lineWidth: 5)
                        )
                        .padding(.horizontal)
                        .padding(.bottom)
                        .onTapGesture {
                            if efir != radioPlayer.efir {
                                radioPlayer.initPlayer(url: efir.streamUrl)
                                radioPlayer.play(efir)
                            } else {
                                if !radioPlayer.isPlaying {
                                    radioPlayer.play(efir)
                                } else {
                                    radioPlayer.stop()
                                }
                            }
                        }
                }
                .tabItem {
                    Image(systemName: "antenna.radiowaves.left.and.right")
                    Text("\(radioPlayer.isPlaying ? "Playing: " : "Paused:") \(radioPlayer.efir?.name ?? " select radio station to play")")
                }
            }
        }
    }
}

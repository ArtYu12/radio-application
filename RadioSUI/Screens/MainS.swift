//
//  RadioPlayer.swift
//  RadioSUI
//
//  Created by brfsu on 24.04.2024.
//
import SwiftUI

struct MainS: View {
    @StateObject var radioPlayer = RadioPlayer.instance
    @StateObject var fetcher = RadioFetcher.shared
    @State private var showingPlayer = false
    
    var body: some View {
        if fetcher.isLoading {
            ProgressView()
                .progressViewStyle(.circular)
        } else {
            VStack {
                if fetcher.efirs.count > 0 {
                    Button {
                        if radioPlayer.efir != nil {
                            showingPlayer = true
                        }
                    } label: {
                        if !radioPlayer.isPlaying {
                            if radioPlayer.efir == nil {
                                Text("Select radio station to play")
                            } else {
                                Text("Paused: \(radioPlayer.efir?.name ?? "Unknown")")
                            }
                        } else {
                            Text("Playing: \(radioPlayer.efir?.name ?? "Unknown")")
                        }
                    }
                }
                
                TabView {
                    VStack {
                        TextField("Search stations", text: $fetcher.searchText)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .padding()
                        
                        List(fetcher.filteredEfirs) { efir in
                            ZStack {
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
                                        playPause(efir: efir)
                                    }
                                
                                VStack {
                                    Spacer()
                                    HStack {
                                        Spacer()
                                        ButtonHeartV(efir: efir, fetcher: fetcher)
                                                    .padding()
                                    }
                                }
                            }
                        }
                    }
                    .tabItem {
                        Image(systemName: "antenna.radiowaves.left.and.right")
                        Text("Radios")
                    }
                    
                    VStack {
                        if fetcher.favEfirs.count > 0 {
                            List(fetcher.favEfirs) { efir in
                                ZStack {
                                    EfirV(efir: efir)
                                        .listRowSeparator(.hidden)
                                        .cornerRadius(10)
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 16)
                                                .stroke(efir.randomColor, lineWidth: 5)
                                        )
                                        .padding(.horizontal)
                                        .padding(.bottom)
                                        .onTapGesture {
                                            playPause(efir: efir)
                                        }
                                    
                                    VStack {
                                        Spacer()
                                        HStack {
                                            Spacer()
                                            ButtonHeartV(efir: efir, fetcher: fetcher)
                                                        .padding()
                                        }
                                    }
                                }
                            }
                        } else {
                            Text("No favorites")
                                .foregroundColor(.gray)
                        }
                    }
                    .tabItem {
                        Image(systemName: "heart")
                        Text("Favorites")
                    }
                    
                    VStack {
                        if fetcher.recentEfirs.count > 0 {
                            List(fetcher.recentEfirs) { efir in
                                ZStack {
                                    EfirV(efir: efir)
                                        .listRowSeparator(.hidden)
                                        .cornerRadius(10)
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 10)
                                                .stroke(efir.randomColor, lineWidth: 5)
                                        )
                                        .padding(.horizontal)
                                        .padding(.bottom)
                                        .onTapGesture {}
                                    
                                    VStack {
                                        Spacer()
                                        HStack {
                                            Spacer()
                                            ButtonHeartV(efir: efir, fetcher: fetcher)
                                                        .padding()
                                        }
                                    }
                                }
                            }
                        } else {
                            Text("No recent stations")
                                .foregroundColor(.gray)
                        }
                    }
                    .tabItem {
                        Image(systemName: "clock")
                        Text("Recent")
                    }
                }
            }
            .sheet(isPresented: $showingPlayer) {
                PlayerView()
            }
            .onChange(of: radioPlayer.efir) { _ in
                if radioPlayer.efir != nil {
                    showingPlayer = true
                }
            }
        }
    }
    
    private func playPause(efir: EfirM?) {
        if let efir = efir {
            if efir.name != radioPlayer.efir?.name {
                radioPlayer.initPlayer(url: efir.streamUrl)
                radioPlayer.play(efir)
            }
            showingPlayer = true
        }
    }
}

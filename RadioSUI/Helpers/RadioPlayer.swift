//
//  RadioPlayer.swift
//  RadioSUI
//
//  Created by brfsu on 24.04.2024.
//
import MediaPlayer
import AVKit

class RadioPlayer: ObservableObject {
    static let instance = RadioPlayer()
    var player = AVPlayer()
    
    @Published var isPlaying = false
    @Published var efir: EfirM? = nil
    
    init() {
        
    }
    
    func initPlayer(url: String) {
        guard let url = URL(string: url) else { return }
        let playerItem = AVPlayerItem(url: url)
        player = AVPlayer(playerItem: playerItem)
        player.volume = 1
    }

    func play(_ efir: EfirM) {
        if self.efir?.name != efir.name {
            initPlayer(url: efir.streamUrl)
        }
        self.efir = efir
        player.play()
        isPlaying = true
        RadioFetcher.shared.addToRecent(efir: efir)
    }
    
    func stop() {
        isPlaying = false
        player.pause()
    }
    
    func playNext(in efirs: [EfirM]) {
        guard let currentEfir = efir, let currentIndex = efirs.firstIndex(where: { $0.name == currentEfir.name }) else { return }
        
        let nextIndex = (currentIndex + 1) % efirs.count
        let nextEfir = efirs[nextIndex]
        play(nextEfir)
    }
    
    func playPrevious(in efirs: [EfirM]) {
        guard let currentEfir = efir, let currentIndex = efirs.firstIndex(where: { $0.name == currentEfir.name }) else { return }
        
        let previousIndex = (currentIndex - 1 + efirs.count) % efirs.count
        let previousEfir = efirs[previousIndex]
        play(previousEfir)
    }
}

//
//  RadioPlayer.swift
//  RadioSUI
//  Created by brfsu on 24.04.2024.
//
import MediaPlayer
import AVKit

class RadioPlayer: ObservableObject {
    static let instance = RadioPlayer()
    var player = AVPlayer()
    
    @Published var isPlaying = false
    @Published var efir: EfirM? = nil
    
    init() { }
    
    func initPlayer(url: String) {
        guard let url = URL(string: url) else { return }
        let playerItem = AVPlayerItem(url: url)
        player = AVPlayer(playerItem: playerItem)
    }

    func play(_ efir: EfirM) {
        self.efir = efir
        player.volume = 1
        player.play()
        isPlaying = true
    }
    
    func stop() {
        isPlaying = false
        player.pause()
    }
}

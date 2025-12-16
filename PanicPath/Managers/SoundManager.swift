import SwiftUI
import AVFoundation
import Combine

@MainActor
class SoundManager: ObservableObject {
    
    static let shared = SoundManager()
    
    @Published var isMusicOn: Bool {
        didSet {
            defaults.set(isMusicOn, forKey: musicKey)
            
            if isMusicOn {
                playMusic()
            } else {
                stopMusic()
            }
        }
    }
    
    private let defaults = UserDefaults.standard
    private var audioPlayer: AVAudioPlayer?
    
    private let musicKey = "appmusic"
    private let musicName = "music"
    
    private init() {
        self.isMusicOn = defaults.bool(forKey: musicKey)
        
        setupAudio()
        loadMusic()
    }
    
    func playMusic() {
        guard isMusicOn, let player = audioPlayer, !player.isPlaying else { return }
        player.play()
    }
    
    func stopMusic() {
        audioPlayer?.pause()
    }
    
    private func setupAudio() {
        do {
            try AVAudioSession.sharedInstance().setCategory(.ambient, mode: .default)
            try AVAudioSession.sharedInstance().setActive(true)
        } catch {}
    }
    
    private func loadMusic() {
        guard let url = Bundle.main.url(forResource: musicName, withExtension: "mp3") else { return }
        
        do {
            audioPlayer = try AVAudioPlayer(contentsOf: url)
            audioPlayer?.numberOfLoops = -1
            audioPlayer?.prepareToPlay()
        } catch {}
    }
}

//
//  AVPlayer.swift
//  SwiftUITrain
//
//  Created by Jonathan Agustin Gracia Mancilla on 12/11/25.
//


import AVFoundation
import Foundation
import Combine

@MainActor
class AudioPlayerManager: NSObject , ObservableObject, @preconcurrency AVAudioPlayerDelegate {
    static let shared = AudioPlayerManager()
    var musicPalyer: AVAudioPlayer?
    var effectsPalyer: AVAudioPlayer?
    @Published var isPlaying = false
    @Published var currentSongIndex = 0
    @Published var playlist: [String] = []

    override init() {
    }
    
    func setupAudioSession() {
        do {
            try AVAudioSession.sharedInstance().setCategory(.playback, mode: .default, options: [])
            try AVAudioSession.sharedInstance().setActive(true)
        } catch {
            print("Error al configurar la sesión de audio: \(error.localizedDescription)")
        }
    }
    
    func minimizeMusicVolume() {
        musicPalyer?.setVolume(0.5, fadeDuration: 0)
    }
    
    func soundEffect(name: String) {
        guard let url = Bundle.main.url(forResource: name, withExtension: "mp3") else { return }
        do {
            minimizeMusicVolume()
            effectsPalyer = try AVAudioPlayer(contentsOf: url)
            effectsPalyer?.numberOfLoops = 1
            effectsPalyer?.delegate = self
            effectsPalyer?.play()
        } catch {
            print("Error al cargar el audio: \(error.localizedDescription)")
        }
    }

    func playPause() {
        guard !playlist.isEmpty else { return }

        if isPlaying {
            musicPalyer?.pause()
        } else {
            if musicPalyer == nil {
                loadAndPlay(index: currentSongIndex)
            } else {
                musicPalyer?.play()
            }
        }
        isPlaying.toggle()
    }
    
    func stop() {
        musicPalyer?.stop()
        musicPalyer?.currentTime = 0
        musicPalyer = nil
        isPlaying = false

    }
    
    func playNext() {
        currentSongIndex = (currentSongIndex + 1) % playlist.count
        loadAndPlay(index: currentSongIndex)
    }

    func playPrevious() {
        currentSongIndex = (currentSongIndex - 1 + playlist.count) % playlist.count
        loadAndPlay(index: currentSongIndex)
    }
    
    private func loadAndPlay(index: Int) {
        let songName = playlist[index]
        if let path = Bundle.main.path(forResource: songName, ofType: "mp3") {
            let url = URL(fileURLWithPath: path)
            do {
                musicPalyer = try AVAudioPlayer(contentsOf: url)
                musicPalyer?.delegate = self
                musicPalyer?.volume = 0.2
                musicPalyer?.play()
                isPlaying = true
            } catch {
                print("No se pudo cargar el archivo de audio: \(error.localizedDescription)")
                isPlaying = false
            }
        } else {
            print("Archivo de audio no encontrado: \(songName)")
            isPlaying = false
        }
    }
    
    func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
        if flag {
            playNext()
        }
        musicPalyer?.volume = 1
    }
}


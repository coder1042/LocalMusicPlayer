import Foundation
import MediaPlayer
import Combine

final class MusicPlayerManager: NSObject, ObservableObject {
    private let player = MPMusicPlayerController.systemMusicPlayer()

    @Published var isPlaying = false
    @Published var nowPlayingItem: MPMediaItem?
    @Published var queue: [MPMediaItem] = []
    @Published var repeatMode: MPMusicRepeatMode = .none
    @Published var shuffleMode: MPMusicShuffleMode = .off

    override init() {
        super.init()
        player.repeatMode = repeatMode
        player.shuffleMode = shuffleMode
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(handleStateChanged),
            name: .MPMusicPlayerControllerPlaybackStateDidChange,
            object: player
        )
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(handleNowPlayingChanged),
            name: .MPMusicPlayerControllerNowPlayingItemDidChange,
            object: player
        )
        player.beginGeneratingPlaybackNotifications()
        refreshState()
    }

    deinit {
        player.endGeneratingPlaybackNotifications()
    }

    @objc private func handleStateChanged() {
        DispatchQueue.main.async { self.refreshState() }
    }

    @objc private func handleNowPlayingChanged() {
        DispatchQueue.main.async { self.refreshState() }
    }

    private func refreshState() {
        isPlaying = player.playbackState == .playing
        nowPlayingItem = player.nowPlayingItem
        queue = player.queue?.items ?? []
    }

    func setQueue(with items: [MPMediaItem]) {
        player.setQueue(with: MPMediaItemCollection(items: items))
        queue = items
        play()
    }

    func play() { player.play() }
    func pause() { player.pause() }
    func togglePlayPause() { isPlaying ? pause() : play() }
    func skipToNext() { player.skipToNextItem() }
    func skipToPrevious() { player.skipToPreviousItem() }

    func toggleRepeat() {
        repeatMode = repeatMode == .none ? .all : (repeatMode == .all ? .one : .none)
        player.repeatMode = repeatMode
    }

    func toggleShuffle() {
        shuffleMode = shuffleMode == .off ? .songs : .off
        player.shuffleMode = shuffleMode
    }
}

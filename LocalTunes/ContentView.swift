import SwiftUI
import MediaPlayer

struct ContentView: View {
    @EnvironmentObject private var player: MusicPlayerManager
    @State private var showingPicker = false

    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                nowPlayingSection
                Divider()
                queueSection
            }
            .navigationTitle("LocalTunes")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showingPicker = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
        }
        .sheet(isPresented: $showingPicker) {
            MediaPickerView { items in
                guard !items.isEmpty else { return }
                player.setQueue(with: items)
            }
        }
    }

    private var nowPlayingSection: some View {
        VStack(spacing: 16) {
            if let item = player.nowPlayingItem {
                if let artwork = item.artwork {
                    let image = artwork.image(at: CGSize(width: 600, height: 600))
                    Image(uiImage: image)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .clipShape(RoundedRectangle(cornerRadius: 16))
                        .shadow(radius: 8)
                        .padding(.horizontal, 40)
                }
                Text(item.title ?? "Unknown Title")
                    .font(.title2.bold())
                    .lineLimit(1)
                Text(item.artist ?? "Unknown Artist")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            } else {
                Image(systemName: "music.note")
                    .font(.system(size: 64))
                    .foregroundColor(.secondary)
                    .padding(.top, 40)
                Text("Tap + to pick music from your library")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }

            HStack(spacing: 48) {
                Button(action: player.skipToPrevious) {
                    Image(systemName: "backward.fill").font(.title)
                }
                Button(action: player.togglePlayPause) {
                    Image(systemName: player.isPlaying ? "pause.circle.fill" : "play.circle.fill")
                        .font(.system(size: 64))
                }
                Button(action: player.skipToNext) {
                    Image(systemName: "forward.fill").font(.title)
                }
            }
            .padding(.top, 8)

            HStack(spacing: 32) {
                Button(action: player.toggleRepeat) {
                    Image(systemName: player.repeatMode == .one
                          ? "repeat.1"
                          : "repeat")
                        .foregroundColor(player.repeatMode == .none ? .primary : .accentColor)
                }
                Button(action: player.toggleShuffle) {
                    Image(systemName: "shuffle")
                        .foregroundColor(player.shuffleMode == .off ? .primary : .accentColor)
                }
            }
            .padding(.bottom, 16)
        }
    }

    private var queueSection: some View {
        List {
            Section("Up Next") {
                if player.queue.isEmpty {
                    Text("No songs queued").foregroundColor(.secondary)
                }
                ForEach(Array(player.queue.enumerated()), id: \.offset) { index, item in
                    HStack {
                        if item == player.nowPlayingItem {
                            Image(systemName: "speaker.wave.2.fill")
                                .foregroundColor(.accentColor)
                        }
                        VStack(alignment: .leading) {
                            Text(item.title ?? "Unknown Title")
                                .font(.body)
                                .lineLimit(1)
                            Text(item.artist ?? "Unknown Artist")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        Spacer()
                        if item.playbackDuration > 0 {
                            Text(timeString(item.playbackDuration))
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                    .contentShape(Rectangle())
                    .onTapGesture {
                        let tail = Array(player.queue[index...])
                        player.setQueue(with: tail)
                    }
                }
            }
        }
        .listStyle(.plain)
    }

    private func timeString(_ seconds: TimeInterval) -> String {
        let mins = Int(seconds) / 60
        let secs = Int(seconds) % 60
        return String(format: "%d:%02d", mins, secs)
    }
}

# LocalTunes

A minimal iPhone-only music player that plays songs from the device's music
library and **keeps playing when the phone is locked** or the app is in the
background.

How it works:
- Songs are picked from the on-device music library with `MPMediaPickerController`.
- Playback uses `MPMusicPlayerController.systemMusicPlayer`, which continues in
  the background, shows on the Lock Screen, and supports Control Center,
  headphone/Bluetooth, and CarPlay remote controls automatically.
- The `UIBackgroundModes: audio` capability enables background/locked playback.

## Setup (Xcode, macOS — required to build)

Xcode cannot be created from Linux, so create the project and drop in these files:

1. Xcode → File → New → Project → **iOS App**
   - Product Name: `LocalTunes`
   - Interface: **SwiftUI**, Language: **Swift**
   - Uncheck all tests if you like.
2. Replace the auto-generated `LocalTunesApp.swift` and `ContentView.swift`
   with the files in `LocalTunes/`, and add `MusicPlayerManager.swift` and
   `MediaPickerView.swift` to the same target.
3. **Background audio**: open the target → **Signing & Capabilities** →
   **+ Capability** → **Background Modes** → check **Audio, AirPlay, and
   Picture in Picture**.
4. Plug in your iPhone, select it as the run destination, and press Cmd+R
   (a real device is required; MPMediaPickerController is unavailable in the
   simulator).

## Usage

1. On first launch, allow access to your music library when prompted
   (Settings → Privacy → Media & Apple Music if you change your mind).
2. Tap **+** to pick songs from your phone's library.
3. Press play, lock the phone — music keeps playing with lock-screen controls.

## Notes & limitations

- Songs must exist in the device's Music library (synced from a computer,
  iTunes Match, or purchased). DRM-protected Apple Music catalog tracks are
  handled by `systemMusicPlayer` but the queue comes from your library.
- iPhone only; iOS 15+ recommended.

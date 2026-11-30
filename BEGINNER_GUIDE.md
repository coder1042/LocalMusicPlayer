# LocalTunes — Beginner Setup Guide (No Experience Needed)

This guide takes you from zero to playing music on your iPhone with the app
running. Follow every step in order. Total time: about 30–45 minutes.

## What you need before starting

1. **A Mac computer** — this is required. iPhone apps can only be built with
   Apple's tool "Xcode", which only runs on macOS. There is no way around this.
2. **Your iPhone** and its charging cable (the cable that plugs into the Mac).
3. **An Apple ID** — the same one you use on your iPhone. Free is fine; you do
   NOT need a paid developer account to run the app on your own phone.

## Step 1 — Install Xcode

1. On the Mac, open the **App Store** (blue icon with an "A").
2. Search for **Xcode**.
3. Click **Get / Install**. It is free, but large (~10 GB) — this takes a
   while. Let it finish completely.

## Step 2 — Download this project's code

Two easy options:

- **Option A (GitHub webpage):** Go to the repository's Code page, click the
  green **Code** button → **Download ZIP**. Then double-click the ZIP to
  unzip it.
- **Option B (command line):** if you know Terminal, `git clone` the repo and
  check out the PR branch.

## Step 3 — Create the Xcode project

These Swift files need an Xcode "project shell" around them:

1. Open **Xcode** → **Create New Project** (or File → New → Project).
2. Choose the **iOS** tab → **App** → **Next**.
3. Fill in:
   - Product Name: `LocalTunes`
   - Team: select your team (if none, click "Add Account" and sign in with your
     Apple ID)
   - Organization Identifier: anything unique, e.g. `com.yourname.localtunes`
   - Interface: **SwiftUI**
   - Language: **Swift**
   - Leave "Include Tests" checked or unchecked — doesn't matter.
4. **Next** → choose where to save it (e.g. your Desktop) → **Create**.

## Step 4 — Add the app's code files

1. In Finder, open the downloaded `LocalTunes` folder (inside this project).
   You'll see 4 Swift files.
2. In Xcode's left sidebar, find the yellow `LocalTunes` folder.
3. Delete the auto-generated `ContentView.swift` and
   `LocalTunesApp.swift` (choose "Move to Trash").
4. Drag the 4 Swift files from Finder into the Xcode sidebar, dropping them
   directly onto the yellow `LocalTunes` folder.
5. In the popup that appears, make sure **"Copy items if needed"** and the
   **LocalTunes** target checkbox are both ticked → **Finish**.

## Step 5 — Turn on "keep playing when locked" (critical)

1. In Xcode, click the project name at the very top of the left sidebar.
2. Select the **LocalTunes** target → the **Signing & Capabilities** tab.
3. Click **+ Capability** (top left) → double-click **Background Modes**.
4. In the list that appears, tick **Audio, AirPlay, and Picture in Picture**.

Without this step, music stops the moment you lock the phone.

## Step 6 — Connect your iPhone

1. Plug your iPhone into the Mac with its cable.
2. On the iPhone, tap **Trust** if a popup asks.
3. On the iPhone: open **Settings → Privacy & Security → Developer Mode** →
   turn it on → restart the phone. (If Developer Mode isn't shown yet, it
   appears after the first build attempt.)
4. In Xcode's top toolbar, click the device selector (it says
   "iPhone 15" or similar) and choose **your actual iPhone's name**.

## Step 7 — Run the app

1. Press the **▶ Play** button (top left of Xcode, or Cmd+R).
2. First time: a message says the app is from an "unverified/untrusted
   developer". To fix, on the iPhone go to **Settings → General → VPN &
   Device Management** → tap your Apple ID → **Trust**.
3. If Xcode asks to enable Developer Mode or register the device, follow its
   prompts (it does this for you).
4. The app opens on your phone.

## Step 8 — Play music and lock the phone

1. The first time you tap **+** and pick songs, iOS asks for access to your
   music library — tap **Allow**. (Songs must already be in the iPhone's
   Music app: synced from a computer, purchased, or in iCloud/iTunes Match.)
2. Select one or more songs → tap **Done**. Music starts playing.
3. Press the side button to **lock the phone** — the music keeps playing.
4. Wake the screen: you'll see the song on the Lock Screen with play/pause
   and skip controls, just like the built-in Music app.

## Troubleshooting

- **Music stops when locked** → you skipped Step 5. Do it now.
- **"Untrusted developer" when opening the app** → do the trust step in Step 7.3.
- **No songs in the picker** → sync music to the iPhone first (Finder/iTunes on
  the Mac, or iCloud Music Library).
- **Signing errors in Xcode** → Xcode → Settings → Accounts → add your Apple
  ID, then pick it as the Team in Step 3.
- **Can't find your device in Xcode** → use a real cable (not a charge-only
  cable), tap Trust on the phone, and check Developer Mode is on.

# AK Grab

An Android app that downloads any link (video, audio, or files) straight to your phone.

- The engine runs entirely on-device (`yt-dlp` + `QuickJS` + `ffmpeg`) — no server, no subscription.
- Videos save to `Movies/AK Grab`, audio to `Music/AK Grab`, and other files to `Downloads/AK Grab`.
- Distributed as signed APKs via GitHub **Releases** (not on Google Play).

## Install
Download the latest `APK` from the **Releases** page, allow **"Install from unknown sources"** when Android prompts, and install.
New releases install cleanly over older ones (same signing key).

## Features (`v3.0.71`)
- **Quick Share Panel:** Share (or Open with) **AK Grab** from YouTube, TikTok, Instagram, or Chrome to open a compact bottom panel with the title, available qualities, and sizes — without launching the full app. Pick `AUTO` at the top if you are in a hurry.
- **Real Quality Picker:** Formats are read directly from the link itself (`1080p`, `720p`, etc.) instead of hardcoded presets.
- **Smart Queue:** Queue multiple links at once, pick quality per link, and track status per row with `Stop all`, `Retry failed`, and `Wi-Fi only`. A batch that completes with some failures clearly shows `PARTIAL` in amber instead of `DONE`.
- **Playlists:** Auto-detects `list=` URLs, supports a `From / To` range, and saves numbered files into a playlist folder.
- **Trim Before Download:** Downloads only the selected section (`--download-sections`). The `TRIMMED` badge only appears when the file was actually cut.
- **Subtitles (`.srt`):** Choose from available subtitle tracks (manual or auto-generated) and save a `.srt` file.
- **SponsorBlock:** Optional automatic skipping/cutting of sponsor segments.
- **Audio & Conversion:** Download MP3 (`320` / `192` / `128` kbps) or M4A with cover art and metadata, plus convert existing downloaded videos to MP3 inside the app.
- **Filename Templates:** Customize output names with templates like `%(uploader)s - %(title)s.%(ext)s`.
- **Built-in Video Player:** Includes **Picture-in-Picture (PiP)** support.
- **Library & File Management:** Shows free storage, file details (source URL, trim range, path with copy button), rename, delete, and single or multi-file sharing.
- **Supported Sites Browser:** Searchable site list refreshed directly from the engine.
- **Background Downloads:** Progress notification with a **Cancel** action, and resilient resumption after connection drops, process kills, or device restarts.
- **Safe In-App Updates:** Checks the latest GitHub release and verifies version-bound file size and SHA before installing (`Update` / `Later` — never installs without your confirmation).
- **YouTube Support:** Uses WebView BotGuard PO tokens plus `yt_dlp_ejs` (QuickJS) with client fallback order (`android_vr` -> `web+token` -> `ios` -> `tv`).
- **Logs & Engine Updates:** Full attempt logs with `Verbose` mode and `Copy log`, automatic engine updates every 24 hours, and a manual update button.
- **0 ads · 0 tracking · No account required.**

## Sign-In (Optional)
Instagram links or private YouTube videos require a one-time sign-in: open the app, go to the **Accounts** card, tap **Sign in**, log in, and return.

## Requirements
- Android 7.0 (API 24) or newer.
- Supported ABIs in the current `universal` APK: **`arm64-v8a`** and **`armeabi-v7a`**.

## Credits
- `youtubedl-android` (GPL-3.0) — `yt-dlp`, Python, and `ffmpeg` on Android.
- `YTDLnis` (GPL-3.0) — YouTube PO token flow (BotGuard in WebView), ported in `PoTokenMinter.kt`.
- `yt-dlp` (`2026.12.12`) and `yt_dlp_ejs` / QuickJS.

## License
Distributed under the **GNU GPL-3.0** license — see [`LICENSE`](LICENSE).

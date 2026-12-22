![AK Grab — On-Device Android Downloader](media/banner.png)

# AK Grab

**Paste a link. Get the file.**

AK Grab is a fast, ad-free Android downloader powered by an on-device **yt-dlp + QuickJS + ffmpeg** engine. Save videos, MP3/M4A audio, subtitles, playlists, and direct files from almost any link — with no remote server, no subscription, and no account required.

---

## Screenshots

![AK Grab Screenshots: Home, Quality Picker, Quick Share Panel, and Library](media/screenshots-strip.png)

| Home & Link Input | Real Quality Picker | Quick Share Panel | Library & Options |
| :---: | :---: | :---: | :---: |
| ![Home screen](media/screen-home.png) | ![Quality picker](media/screen-qualities.png) | ![Quick share panel](media/screen-share-panel.png) | ![Options panel](media/screen-options.png) |

---

## Why AK Grab

![AK Grab Key Features](media/features.png)

- **Quick Share Panel:** Share (or Open with) **AK Grab** from YouTube, TikTok, Instagram, or Chrome to pick a quality and start downloading in a compact bottom sheet — without launching the full app. Choose **AUTO** when you just want the best quality immediately.
- **Real Quality Picker:** Reads actual formats directly from the link (`1080p`, `720p`, `480p`, codecs, FPS, and sizes) instead of hardcoded presets.
- **Audio & MP3 Conversion:** Download **MP3** (`320` / `192` / `128` kbps) or **M4A** with embedded cover art and metadata, or convert already-downloaded videos to MP3 inside the app.
- **Smart Queue & Playlists:** Queue multiple links at once with per-link quality selection, `Stop all`, `Retry failed`, and `Wi-Fi only`. Playlists (`list=`) are detected automatically with `From / To` ranges and saved into numbered folders. If any item in a batch fails, status clearly reads `PARTIAL` in amber instead of `DONE`.
- **Trim Before Download:** Save only the clip you want (`--download-sections`) with accurate `TRIMMED` status badges.
- **Subtitles & SponsorBlock:** Download manual or auto-generated `.srt` subtitle tracks and optionally cut sponsor segments automatically.
- **Built-in Player with PiP:** Watch downloads right from the library with **Picture-in-Picture** support, rename files, share single or multiple items, inspect source links, and copy file paths.
- **Filename Templates & Supported Sites:** Customize output names (e.g., `%(uploader)s - %(title)s.%(ext)s`) and browse/search supported sites directly from the bundled engine.
- **Resilient Background Downloads:** Progress notification with **Cancel**, plus automatic recovery across connection drops, process kills, and device restarts.
- **YouTube Engine & Logs:** WebView BotGuard PO tokens paired with `yt_dlp_ejs` (QuickJS) and smart client fallback (`android_vr` → `web+token` → `ios` → `tv`), full logs with `Verbose` and `Copy log`, plus automatic 24-hour engine updates and manual refresh.
- **Safe In-App Updates:** Checks GitHub Releases and validates version-bound size and SHA before asking to install (`Update` / `Later` — never installs silently).
- **Private by Design:** **0 ads · 0 tracking · No account required.**

---

## Where Files Are Saved

| File Type | Folder |
| --- | --- |
| Video | `Movies/AK Grab` (appears immediately in Gallery) |
| Audio | `Music/AK Grab` |
| Other Files | `Downloads/AK Grab` |

---

## Installation

1. Open the [**Releases**](https://github.com/abdulrahm3nkhalil/ak-grab/releases/latest) page (or install directly through **Komi Store**).
2. Download the latest signed APK (currently `AK-Grab-3.0.71-universal.apk`).
3. Allow **"Install from unknown sources"** when Android prompts, then install.

Updates install cleanly over older versions using the same signing key (`RSA 4096-bit / SHA384withRSA`).

### Requirements
- **Android 7.0 (API 24)** or newer.
- **Supported ABIs:** `arm64-v8a` and `armeabi-v7a` (included in the universal APK).

---

## Optional Sign-In

For private YouTube videos or Instagram links that require authentication:
1. Open **AK Grab** → **Options** → **Accounts**.
2. Tap **Sign in** for YouTube or Instagram, complete login, and return.

---

## Credits & Engine

- [`youtubedl-android`](https://github.com/yausername/youtubedl-android) (**GPL-3.0**) — Python, `yt-dlp`, and `ffmpeg` runtime on Android.
- [`YTDLnis`](https://github.com/deniscerri/ytdlnis) (**GPL-3.0**) — YouTube WebView BotGuard PO token flow ported in `PoTokenMinter.kt`.
- Bundled runtime: **`yt-dlp 2026.12.12`** · **`yt-dlp-ejs 0.9.0`** (QuickJS) · **`Python 3.12`** · **`ffmpeg / ffprobe`**.

---

## License

Distributed under the **GNU General Public License v3.0** — see [`LICENSE`](LICENSE).

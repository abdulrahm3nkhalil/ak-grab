![AK Grab](media/banner.png)

# AK Grab

AK Grab is an Android app that saves video, audio, subtitles and other files from a link straight to your phone. The download engine runs on the device: no server, no account, no subscription, no ads and no tracking.

It is free software under the [GNU GPL-3.0](#license).

## What it does

- **Download from a link.** Paste or share a URL and the app reads the real formats and sizes from the link itself (`1080p`, `720p`, `480p`, audio only, codecs, FPS) instead of offering fixed presets. `AUTO` takes the best video plus the best audio.
- **Share panel.** Share a link to AK Grab from YouTube, TikTok, Instagram or a browser and choose a quality in a compact bottom sheet, without opening the full app.
- **Queue and playlists.** Queue several links with a quality per link, stop all, retry the failed ones, restrict to Wi-Fi. `list=` URLs are recognised as playlists with a from/to range and saved as numbered files.
- **Trim, subtitles, SponsorBlock.** Save only a section of a video, download `.srt` subtitles (manual or auto-generated), and optionally cut or mark sponsor segments.
- **Audio.** MP3 at 320, 192 or 128 kbps, or M4A with cover art and tags, plus converting an already-downloaded video to MP3 inside the app.
- **Library.** Player with picture-in-picture, rename, delete, share one or several files, copy the path, the source URL and the trim range, and a free-space readout.
- **Background downloads.** Progress notification with a cancel action; downloads resume after a dropped connection, a killed process or a reboot.
- **Engine updates and logs.** A full log of each attempt with a verbose mode, an automatic yt-dlp update every 24 hours, and a manual update button.
- **In-app updates.** Checks this repository's latest release and verifies the file size and SHA before offering to install. Nothing installs without your confirmation.

## Screenshots

![Home, quality picker, share panel and library](media/screenshots-strip.png)

| Home | Quality picker | Share panel | Options | Library |
| --- | --- | --- | --- | --- |
| ![Home](media/screen-home.png) | ![Quality picker](media/screen-qualities.png) | ![Share panel](media/screen-share-panel.png) | ![Options](media/screen-options.png) | ![Library](media/screen-library.png) |

## Install the APK

1. Open [Releases](https://github.com/abdulrahm3nkhalil/ak-grab/releases/latest) and download the latest `AK-Grab-<version>-universal.apk` (about 100 MB; `v3.0.71` is 100,511,033 bytes).
2. Android asks for permission to install from this source the first time. Allow it, then install.
3. Open AK Grab and paste a link.

Requirements: Android 7.0 (API 24) or newer, on an `arm64-v8a` or `armeabi-v7a` device. The universal APK contains both ABIs.

### Signing

Current releases are signed with a 4096-bit RSA key (`CN=AK Grab`, SHA-384). Android only installs an update over an app that carries the same signing key, so if you have an older build signed with a different key, uninstall it first and then install the new one. Builds from the same key series install over each other and keep your settings and downloaded files.

### Where files go

| Kind | Folder |
| --- | --- |
| Video | `Movies/AK Grab` |
| Audio | `Music/AK Grab` |
| Other files | `Downloads/AK Grab` |

### Optional sign-in

Private YouTube videos and Instagram links need a signed-in session. Open **Options → Accounts**, tap **Sign in**, finish the login in the page that opens and come back to the app. The session is stored on the device and used by the on-device engine.

## How the engine works

The APK ships a Python 3.12 runtime, QuickJS and ffmpeg 7.1.1 as native libraries and drives them from the app. **yt-dlp is not bundled.** On first use the app downloads it from yt-dlp's own GitHub releases (`api.github.com/repos/yt-dlp/yt-dlp/releases/latest`) and refreshes it every 24 hours or when you press update. The JavaScript support package `yt_dlp_ejs`, which runs on the bundled QuickJS, is fetched the same way. YouTube PO tokens come from a BotGuard page in a hidden WebView (`assets/po_token.html`).

That split is deliberate: a new yt-dlp release can fix a broken site without a new APK.

## Build from source

The source code is in a separate repository: [abdulrahm3nkhalil/ak-grab-app](https://github.com/abdulrahm3nkhalil/ak-grab-app).

| Tool | Version |
| --- | --- |
| JDK | 17 |
| Gradle | 8.13, through the wrapper in the repository |
| Android Gradle Plugin | 8.13.2 |
| Kotlin | 2.3.0 |
| Android SDK platform | 36 (`compileSdk` and `targetSdk` 36, `minSdk` 24) |
| Android build-tools | 36.0.0 |

```bash
git clone https://github.com/abdulrahm3nkhalil/ak-grab-app.git
cd ak-grab-app
./gradlew assembleGithubRelease
```

The APKs land in `app/build/outputs/apk/github/release/`, one per ABI plus the universal APK. Three flavours exist: `github` (the default, what these releases are built from), `foss` and `izzy`; swap the task name for `assembleFossRelease` or `assembleIzzyRelease`.

The build reads `keystore.properties` for a release key (`signingConfig.storeFile`, `signingConfig.storePassword`, `signingConfig.keyAlias`, `signingConfig.keyPassword`). Without that file the release build is signed with the debug key, which is fine for testing on your own device but cannot install over a released build.

The repository's CI (`.github/workflows/android.yml`) builds all three flavours on every push and uploads the APKs as workflow artifacts. It does not publish releases.

## Credits

The full list, with licences, is in [NOTICE](NOTICE). The main ones:

- [youtubedl-android](https://github.com/yausername/youtubedl-android) (GPL-3.0) — the Python, yt-dlp and ffmpeg runtime for Android that the APK embeds. The packaged builds it uses are published from [JunkFood02/youtubedl-android](https://github.com/JunkFood02/youtubedl-android) (GPL-3.0).
- [YTDLnis](https://github.com/deniscerri/ytdlnis) (GPL-3.0) — the YouTube BotGuard PO token page (`assets/po_token.html`) and the flow around it.
- [yt-dlp](https://github.com/yt-dlp/yt-dlp) (Unlicense) and [yt-dlp/ejs](https://github.com/yt-dlp/ejs) (Unlicense) — the download engine, fetched at runtime.
- [QuickJS](https://bellard.org/quickjs/) (MIT), [Python](https://www.python.org/) (PSF licence) and [ffmpeg](https://ffmpeg.org/) 7.1.1 (GPL build, includes x264, x265 and rav1e).

## License

AK Grab is released under the **GNU General Public License, version 3**. The full text is in [LICENSE](LICENSE) and at <https://www.gnu.org/licenses/gpl-3.0.html>. It comes with no warranty.

If you redistribute the app or a modified version, GPL-3.0 requires you to keep these terms, to mark what you changed, and to give everyone you distribute to access to the corresponding source under the same licence.

### Where the source is

The app's source is published at <https://github.com/abdulrahm3nkhalil/ak-grab-app> under GPL-3.0, with its own `LICENSE` and `NOTICE`. That tree is the 4.0 codebase, and future releases build from it. The APKs released here up to `v3.0.71` were built from an earlier 3.x codebase, which is not in either repository yet.

For the parts that are fetched rather than shipped, the source is at the projects themselves: [yt-dlp](https://github.com/yt-dlp/yt-dlp) and [yt-dlp/ejs](https://github.com/yt-dlp/ejs). The Python, ffmpeg and QuickJS builds inside the APK are produced by youtubedl-android's build scripts (`BUILD_PYTHON.md` and `BUILD_FFMPEG.md` in that repository).

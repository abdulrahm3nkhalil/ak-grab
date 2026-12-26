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

The APK ships a Python 3.12 runtime, QuickJS and ffmpeg 7.1.1 as native libraries and drives them from the app. **yt-dlp is not bundled.** On first use the app downloads it from yt-dlp's own GitHub releases (`api.github.com/repos/yt-dlp/yt-dlp/releases/latest`) and refreshes it every 24 hours or when you press update. The JavaScript support package `yt_dlp_ejs` runs on the bundled QuickJS. YouTube PO tokens come from a BotGuard page in a hidden WebView (`assets/po_token.html`).

That split is deliberate: a new yt-dlp release can fix a broken site without a new APK.

## Build from source

The buildable tree is a separate repository: [abdulrahm3nkhalil/ak-grab-app](https://github.com/abdulrahm3nkhalil/ak-grab-app). It is the fork of YTDLnis that AK Grab's own code lives in now, and the releases after 3.x are cut from it. The 3.x APKs on the Releases page were built from the 3.x tree, whose source is on the [`source-3.0.71`](https://github.com/abdulrahm3nkhalil/ak-grab/tree/source-3.0.71) branch of this repository (see [Where the source is](#where-the-source-is)).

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

The APKs land in `app/build/outputs/apk/github/release/`, one per ABI plus the universal APK. Three flavours exist: `github` (the default), `foss` and `izzy`; swap the task name for `assembleFossRelease` or `assembleIzzyRelease`.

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

Everything the app ships, and everything it fetches while running, has its source published.

**AK Grab 3.x, the APKs on this page.** Every release here up to `v3.0.71` was built from the 3.x codebase. Its source is published in this repository on the branch [`source-3.0.71`](https://github.com/abdulrahm3nkhalil/ak-grab/tree/source-3.0.71), tagged `source-3.0.71`, and the [v3.0.71 release notes](https://github.com/abdulrahm3nkhalil/ak-grab/releases/tag/v3.0.71) link to it. The original project directory was lost, so that tree was recovered from the published APK (`SHA-256 be7a8ce7d45459dc7a488fac49465566ffeeb672e490c9e9717f1b5a9f52140c`); `RECOVERY.md` there records how it was recovered and what could not be recovered cleanly. It is decompiled reference source: it reads, it does not build.

**AK Grab's own code now.** Development continues in the fork of YTDLnis at [ak-grab-app](https://github.com/abdulrahm3nkhalil/ak-grab-app), under GPL-3.0 with its own `LICENSE` and `NOTICE`, and the releases after 3.x are cut from it.

**What the APK embeds** comes from upstream projects that publish their own source:

- The youtubedl-android classes (`com.yausername.youtubedl_android`): [yausername/youtubedl-android](https://github.com/yausername/youtubedl-android).
- The Python 3.12, ffmpeg 7.1.1 and QuickJS payloads (`libpython.zip.so`, `libffmpeg.zip.so`, `libqjs.so`) are the packaged builds published from [JunkFood02/youtubedl-android](https://github.com/JunkFood02/youtubedl-android). That repository holds their source and the build recipes (`BUILD_PYTHON.md`, `BUILD_FFMPEG.md`), and ffmpeg's own source is at [ffmpeg.org](https://ffmpeg.org/download.html).
- `assets/po_token.html` is YTDLnis's file, unchanged: [deniscerri/ytdlnis](https://github.com/deniscerri/ytdlnis).

**What is fetched at runtime is not GPL.** yt-dlp and yt-dlp/ejs are released under the Unlicense, and the app downloads them from yt-dlp's own GitHub releases. Their source is [yt-dlp](https://github.com/yt-dlp/yt-dlp) and [yt-dlp/ejs](https://github.com/yt-dlp/ejs). No GPL component is downloaded at runtime. The GPL components are the ones inside the APK, listed above and in [NOTICE](NOTICE).

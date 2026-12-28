![AK Grab](media/banner.png)

# AK Grab

**Paste a link. Get the file.**

AK Grab downloads video and audio from a link straight to your phone. The engine is yt-dlp running
on the device: no server, no account, no ads, no tracking.

Free software under the [GNU GPL-3.0](LICENSE).

![Everything on-device: quick share panel, real quality picker, queue and playlists, trim and SponsorBlock, subtitles and MP3, built-in picture-in-picture player](media/features.png)

## Screenshots

![AK Grab: the home screen, the formats a link offers, and More options](media/screenshots-strip.png)

| More options, per download | The download notification |
| --- | --- |
| ![More options](media/more-options.png) | ![Download notification](media/notification.png) |

Captured on a 1080x1920 phone at 420 dpi, on the build in the latest release.

## What it does

- **One link, one button.** Paste a link into the home screen, press DOWNLOAD, and the app reads the
  formats the source actually offers and shows them as a list: resolution, audio only, or the best
  video with the best audio.
- **Share sheet.** Share a link to AK Grab from any app and pick a quality in a sheet that opens over
  what you were doing, without leaving it.
- **A queue you can watch.** Every download gets a row with its title, resolution, size and a bar that
  moves as the file arrives. Downloads keep running when the app is in the background, and a
  notification shows the progress.
- **Options per download.** Subtitles, SponsorBlock, cut and crop, the file name and the folder are
  set in the sheet's More options, and only what you change applies to that download.
- **Tags written into the file.** Album, album artist, track number, disc number and composer for
  audio; show, season, episode number, episode title, network and keywords for video; year, genre and
  language for both. Set them in More options, or let Fill from the link take what the link already
  knows, and the file itself carries them, so any player shows them.
- **Files where you expect them.** Saved to `Movies/AK Grab` or `Music/AK Grab`, where the gallery and
  the Files app see them.
- **Library.** Everything downloaded, with the size of each file.

## Where files are saved

| File type | Folder |
| --- | --- |
| Video | `Movies/AK Grab` |
| Audio | `Music/AK Grab` |
| Anything else | `Downloads/AK Grab` |

## Install

1. Open [Releases](https://github.com/abdulrahm3nkhalil/ak-grab/releases/latest) and download the
   `AK-Grab-<version>-universal.apk` asset of the newest release. Each release notes the file's
   SHA-256.
2. Android asks for permission to install from this source the first time. Allow it, then install.
3. Open AK Grab and paste a link.

Requirements: Android 7.0 (API 24) or newer, on an `arm64-v8a` or `armeabi-v7a` device. The universal
APK contains both.

### Updating from 3.0.71

**Uninstall 3.0.71 first, then install the latest release.** The signing key changed with 4.0, and
Android refuses to install an update whose signature differs from the installed app's. Uninstalling
3.0.71 removes the app's settings and its list of downloads; the files it downloaded stay on the
phone.

From 4.0.1 onward, updates install over each other and keep your settings.

## Source

Releases are published here, on this repository's [Releases](https://github.com/abdulrahm3nkhalil/ak-grab/releases) page.

Every 4.x APK here is built from [abdulrahm3nkhalil/ak-grab-app](https://github.com/abdulrahm3nkhalil/ak-grab-app), the fork of YTDLnis that AK Grab's code lives in. That repository's default branch is `identity`, and it is the branch that carries what ships: the source for a released APK is that branch at the commit the release was built from.

The upstream YTDLnis tree is kept on the [`main`](https://github.com/abdulrahm3nkhalil/ak-grab-app/tree/main) branch of the same repository, as the fork's base. It carries upstream's name and package id, so it is not what these APKs are built from.

The 3.x APKs, up to `v3.0.71`, were built from the 3.x tree. Its source is in this repository on the [`source-3.0.71`](https://github.com/abdulrahm3nkhalil/ak-grab/tree/source-3.0.71) branch, tag `source-3.0.71`. It is decompiled reference source: it reads, it does not build.

### Signing

Releases are signed with the AK Grab release key:

```
Certificate SHA-256: 11:CD:5C:1F:2E:31:CC:EE:11:39:43:27:16:7B:D5:2F:0F:08:72:78:FC:4C:7F:2C:EE:F1:9A:66:D2:78:F0:DA
```

## License

[GNU GPL-3.0](LICENSE). AK Grab is based on [YTDLnis](https://github.com/deniscerri/ytdlnis) by
Denis Cerri; the [NOTICE](NOTICE) file lists what changed.

# AK Grab

Android downloader: paste any link (video, audio, files), it downloads on the phone.

- The engine runs inside the app (yt-dlp + ffmpeg bundled), no server, no subscription.
- Files land in `Download/AK Grab`.
- Distributed as a signed APK on this repo's releases, not on Google Play.

## Install
Download the APK from Releases, allow "install from unknown sources" when Android asks, then install.
New versions install over the old one (same signing key).

## Sign in (optional)
Instagram and private YouTube links need a one-time sign-in: open the app, tap the account button,
sign in, tap DONE. The cookies stay on the phone.

## Credits
- youtubedl-android (GPL-3.0) - yt-dlp, python and ffmpeg on Android.
- YTDLnis (GPL-3.0) - the YouTube PO token flow (BotGuard in a WebView) ported in `PoTokenMinter.kt`.

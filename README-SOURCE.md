# AK Grab 3.0.71 source

This branch holds the source of AK Grab 3.0.71, the build distributed from the
[v3.0.71 release](../../releases/tag/v3.0.71) of this repository. It is published
because the app bundles GPL-3.0 components, so the corresponding source has to be
available to everyone who received the APK.

## What it corresponds to

| | |
|---|---|
| Release | v3.0.71, `AK-Grab-3.0.71-universal.apk` |
| APK SHA-256 | `be7a8ce7d45459dc7a488fac49465566ffeeb672e490c9e9717f1b5a9f52140c` |
| Package | `com.ak.grab` |
| versionName / versionCode | 3.0.71 / 271 |
| minSdk / targetSdk / compileSdk | 24 / 34 / 34 |
| ABIs | arm64-v8a, armeabi-v7a |

That hash is the published release asset. Anyone can re-check it against the
release, and `RECOVERY.md` records the same hash as the APK this tree came from.

## How this tree was produced

The original project directory was lost and was never in this repository, so the
source was recovered from the shipped APK itself:

- **jadx 1.5.7** for the Java sources, the decoded resources and the manifest
- **baksmali 3.0.10** for the app's own bytecode
- **dex2jar 2.4 + CFR 0.152** for the one app method jadx could not decompile
  (`Engine.downloadNow`)

`RECOVERY.md` has the full account, including the 33 files that carry a
`Method not decompiled` stub and why only one of them is app code.

## What is here

- `sources/app/com/ak/grab/` the app's 29 classes, readable Java, original class
  names, no obfuscation
- `smali/com/ak/grab/` the app's bytecode, 132 files
- `classes.dex` the original bytecode from the APK
- `AndroidManifest.xml` decoded and readable
- `resources/res/` decoded layouts, strings, drawables and mipmaps
- `resources/assets/www/` the WebView front end (`app.js`, `panel.*`,
  `style.css`, fonts, logo), byte identical to the APK
- `recovered-gaps/Engine.java` the CFR version of `Engine`, with the method jadx lost

Not included: `resources/lib/` (third-party native binaries) and
`sources/libraries/` (decompiled third-party code). Those are unmodified
upstream libraries whose own source is published by their projects, and
`RECOVERY.md` lists each one with its upstream.

## What this is not

It is not a buildable Gradle project. It is reference source: read it, learn from
it, reimplement from it. `gradlew assembleRelease` will not work here, which is
also the first thing `RECOVERY.md` says.

## Licence

GPL-3.0, full text in `LICENSE`. The app embeds or fetches GPL-licensed work:
youtubedl-android, YTDLnis, yt-dlp, ffmpeg, Python and QuickJS. `RECOVERY.md`
lists each component with its upstream project.

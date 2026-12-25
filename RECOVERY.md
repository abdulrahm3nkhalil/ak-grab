# AK Grab 3.0.71 - source recovery

Reference source tree decompiled from the shipped APK, made because the original
project was lost and was never in the git repo.

**Source APK:** `AK-Grab-3.0.71-universal.apk`
**SHA-256:** `be7a8ce7d45459dc7a488fac49465566ffeeb672e490c9e9717f1b5a9f52140c`
**Package:** `com.ak.grab` | **versionName** 3.0.71 | **versionCode** 271
**minSdk** 24 | **targetSdk** 34 | **compileSdk** 34
**ABIs:** arm64-v8a, armeabi-v7a

This is decompiled reference code. It is not a buildable project and it is not
the original Kotlin. Read it to understand or reimplement the app, do not expect
`gradlew assembleRelease` to work.

## How it was produced

- **jadx 1.5.7** (CLI, `--show-bad-code`, resources and manifest included) for the
  Java sources and the decoded resources.
- **baksmali 3.0.10** for the app's own bytecode (`smali/`), because one method
  failed to decompile.
- **dex2jar 2.4 + CFR 0.152** as a second decompiler to recover that one method
  (`recovered-gaps/Engine.java`).

jadx reported 94 errors across the whole dex. 33 files contain a
`Method not decompiled` stub, and exactly **one** of those is in app code:
`Engine.downloadNow`. Everything else is in androidx/kotlin/coroutines internals
that nobody needs to read. That method is fully present in
`recovered-gaps/Engine.java` (CFR output, line 797) and in `smali/`.

## What is here

| Path | Contents |
| --- | --- |
| `AndroidManifest.xml` | Decoded manifest, readable text |
| `sources/app/com/ak/grab/` | The app's 29 classes, Java, original class names (no obfuscation) |
| `sources/libraries/` | Decompiled third-party code (androidx, kotlin, kotlinx, jackson, guava, yausername, org.*) |
| `smali/com/ak/grab/` | App bytecode, 132 files including synthetic lambdas |
| `classes.dex` | Original bytecode, 7,755,720 bytes |
| `recovered-gaps/Engine.java` | CFR version of `Engine`, contains the `downloadNow` body jadx lost |
| `resources/res/` | Decoded resources: layouts, values/strings, drawables, mipmaps |
| `resources/assets/` | `assets/www/` WebView UI and `po_token.html`, byte-identical to the APK |
| `resources/lib/` | Native libraries as shipped (third-party binaries, no source) |
| `resources/META-INF/` | Signing cert (`CERT.RSA`), library version stamps |
| `resources/kotlin-tooling-metadata.json` | Build toolchain versions left in by the Kotlin plugin |

The app is not mostly Java. A large part of it is a hand-written WebView UI:
`app.js` (3,350 lines), `style.css` (2,467), `index.html` (398), `panel.js` (348),
`panel.css` (168), `panel.html` (48). Those files came out of the APK unmodified
and readable, so the whole front end is recovered intact.

## Where each feature lives

**Share panel.** `SharePanelActivity.java` (197 lines) is the `ACTION_SEND` /
`ACTION_VIEW` entry point. It hosts `panel.html` in a WebView and talks to
`PanelBridge.java` (186 lines). UI and layout in `resources/assets/www/panel.*`.

**Quality parser.** `Engine.buildFormats` (line 432) turns yt-dlp's JSON info into
the quality list the picker shows, sorting with an inlined
`compareByDescending`/`thenByDescending` chain. Audio bitrate handling is in
`AudioQuality.java` (`kbps`, `option`), applied as `--audio-quality` and as
`libmp3lame -b:a` for the MP3 pass.

**Download queue and foreground service.** `DownloadService.java` (358 lines) is
the `dataSync` foreground service. Queue state lives in `Engine`
(`downloadQueue`, `downloadNow`, `inQueue`, `slots` semaphore, `MAX_PARALLEL`),
`Job.java`, `JobStore.java`, `QueueText.java`. Cancellation goes through
`CancelReceiver.java` (`com.ak.grab.CANCEL`), restart through
`BootReceiver.java` and `Engine.resumeIfPending`.

**Trim flow.** `Engine.enforceCut` (line 1357) returns an `Engine.Cut`, and
`Engine.extractAudio` / `ffRun` drive the bundled ffmpeg with
`ProcessBuilder` (`-ss`, `-to`, `-vn`, `libmp3lame`). `PlayerActivity.java`
(446 lines) is the trim and playback UI, with picture-in-picture.

**PoTokenMinter.** `PoTokenMinter.java` (590 lines) mints YouTube PoTokens
in-process. It runs `assets/po_token.html` through the bundled QuickJS engine
(`libqjs.so`), and `Engine.buildRequest` feeds the result in as `visitor`,
`gvsPot` and `playerPot` options.

**Library screen.** `Engine.listSaved`, `listSaved`/`querySaved`, `SavedFile.java`
(URI, mime, size), `History.java`, and the library section of `app.js`. File
handles go out through the `com.ak.grab.files` FileProvider.

**Update checker.** `Updater.java` (1,018 lines) polls
`https://api.github.com/repos/abdulrahm3nkhalil/ak-grab/releases`, compares
versions, downloads the APK, verifies a `sha256:` value from the release body,
and installs it via `REQUEST_INSTALL_PACKAGES`. `API_LIST` and `RELEASE_PAGE`
hold those URLs.

**JS to Java bridge.** `MainActivity.java` (312) plus `Bridge.java` (1,003) expose
the native side to `app.js` through `@JavascriptInterface`. `Settings.java`,
`Folders.java`, `Net.java`, `CookieStore.java` (377), `CookieDates.java`,
`LinkResolver.java`, `ErrorText.java` round out the support code.

## Build facts recovered from the APK

- Gradle **8.5**, Android Gradle Plugin **8.2.2**, Kotlin **1.9.22**
- Java source/target **17** (`kotlin-tooling-metadata.json`)
- Build type `release`, `DEBUG = false` (`BuildConfig.java`)
- Kotlin metadata version 1.9.0 in the class annotations
- Signer: `CN=AK Grab, O=AK, C=EG`, 4096-bit RSA, SHA384withRSA,
  serial `683cb3673f469a79`, valid 2026-12-21 to 2056-12-13
  SHA-256 fingerprint `6D:4F:81:CE:6E:72:E5:43:66:16:CD:21:C2:FE:01:AA:D7:00:FA:48:37:AB:30:A1:3A:D9:08:3F:30:9C:CC:8F`
- Third-party libraries seen in the dex: androidx (appcompat, core, activity,
  fragment, lifecycle, emoji2, savedstate, drawerlayout, vectordrawable,
  cursoradapter, customview, interpolator), kotlin stdlib, kotlinx.coroutines,
  Guava (`com.google.common`), Jackson databind, Apache Commons Compress and
  Commons IO, `com.yausername.youtubedl_android` (the yt-dlp and ffmpeg wrapper),
  the Chromium support-library boundary interfaces, and QuickJS for the PoToken work.

## Original file layout

jadx kept the Kotlin source-file attribute, so the original file names survive. The
project was 24 Kotlin files, all in one package with no subpackages:

```
App.kt              AudioQuality.kt     BootReceiver.kt     Bridge.kt
CancelReceiver.kt   CookieDates.kt      CookieStore.kt      DownloadService.kt
Engine.kt           ErrorText.kt        Folders.kt          History.kt
JobStore.kt         LinkResolver.kt     LoginActivity.kt    MainActivity.kt
Net.kt              PanelBridge.kt      PlayerActivity.kt   PoTokenMinter.kt
QueueText.kt        Settings.kt         SharePanelActivity.kt  Updater.kt
```

`Job`, `SavedFile` and the probe helper were declared inside `Engine.kt`, not in
their own files. There was no `data/`, `ui/` or `net/` package: everything sat in
`com.ak.grab`, and `Engine.kt` was the core at roughly 3,000 lines before
compilation.

## What is missing

- **All Gradle files.** No `settings.gradle`, `build.gradle`, `gradle.properties`,
  wrapper, version catalog, or R8/ProGuard rules. Dependency versions have to be
  inferred from the packages and version stamps in the dex.
- **The original Kotlin.** This is Java produced by a decompiler from Kotlin
  bytecode. Names survive, comments and formatting do not. Suspend functions
  came back as coroutine state machines with `Continuation` parameters, and
  lambdas appear as `$lambda$` helpers and synthetic classes.
- **The signing keystore.** Only the certificate is in the APK. The private key
  cannot be recovered from it.
- **Native sources.** `libffmpeg.so`, `libffprobe.so`, `libpython.so`,
  `libqjs.so` and the compressed `.zip.so` payloads are shipped binaries. The
  code is upstream third-party, but the exact build flags are not recorded here.
- **The yt-dlp payload.** Nothing under `assets/` carries it, so
  `youtubedl-android` fetches it at runtime. It is not recoverable from the APK.
- **Anything that never shipped in the APK:** the original repo history, release
  notes, CI config, and the AAB.

## Could this be turned into something buildable?

Straight answer: **not by running a build on this folder.** The tree is
decompiler output. It has no Gradle files, no pinned dependencies, and Java that
will not compile as written (`@Metadata` blobs, inlined comparator classes,
`Result.m49constructorimpl` style synthetic names, raw `Iterator`/`Object` locals,
`Ref.ObjectRef` coroutine scaffolding).

Three routes, cheapest first:

1. **Rebuild the front end only, reimplement the native shell.** The WebView
   assets are complete and readable. A new project with AGP 8.2.2, Kotlin 1.9.22,
   compileSdk 34, minSdk 24, the decoded manifest and `assets/www` gets you a
   working UI in a day. Then port the 29 classes from this tree as reference,
   in the order Engine, DownloadService, Bridge, Updater, PoTokenMinter, then the
   activities.
2. **Reconstruct a Gradle project around the Java and fix it until it compiles.**
   Realistically several days. `Engine.java` is 3,981 lines with the
   coroutine-heavy `downloadNow` and `downloadQueue`, and every suspend call site
   has to be rewritten by hand. The result would be Java, not Kotlin.
3. **Keep the APK as the artifact and use this tree only as documentation.**
   Fine if the goal is to remember how the app worked rather than to ship it.

Two things to know before starting:

- **You cannot publish this as an update to the existing installs.** The APK is
  signed with a key that is not recoverable. A rebuild with a new keystore needs
  users to uninstall first. The `sha256:` update check in `Updater.java` and the
  GitHub release flow still work with a new key, they just cannot upgrade an
  installed copy in place.
- **The `downloadNow` gap is already covered.** If you port `Engine`, read
  `recovered-gaps/Engine.java` for that method and cross-check against
  `smali/com/ak/grab/Engine.smali` (line 3390) rather than trusting the stub in
  `sources/app/com/ak/grab/Engine.java`.

## Inventory

- 29 app classes (13,669 lines of Java, 3,880 of which are generated `R.java`)
- 2,999 third-party classes
- 132 smali files for `com.ak.grab`
- 590 resource files (`res/`, `assets/`, `lib/`, `META-INF/`, `kotlin/`)
- 3,753 files in the tree, plus this file

`resources/lib/` is about 99 MB of unchanged third-party native binaries. Delete
it before archiving if you only want the readable source. `ak-grab-slim.zip` is
this tree minus `resources/lib/` and `sources/libraries/`, for handing over.

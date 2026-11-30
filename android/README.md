# Hatanya Android

Android host for **https://hatanya.app/**, package **app.hatanya**.
The live website remains the source of the learning content and design. Website
updates are loaded on the next navigation/reload; they do not require a new AAB.
Changes to Android code, permissions or the app icon require a new Play release.
The site must remain HTTPS and compatible with Android System WebView.

## Build and update

Requires Java 17, Gradle 8.13, Android SDK platform 36 / build tools 35.0.0.

```sh
gradle --no-daemon :app:lintRelease :app:bundleRelease \
  -PreleaseVersionCode=2 -PreleaseVersionName=1.0.1
```

The build creates an **unsigned** `app/build/outputs/bundle/release/app-release.aab`.
Sign every upload with the same private upload key. Never commit signing keys,
passwords, service account credentials or signed key backups to this repository.
Increment `releaseVersionCode` for every Google Play upload, including testing.
The first release uses versionCode 1 and versionName 1.0.0.

The GitHub Actions workflow builds and checks the unsigned bundle and debug APK.
Artifacts do not contain private signing material. Distribution APKs must use
Google Play's app signing certificate; the local upload certificate differs.

## Initial validation

Before sending to testers, verify on Android: launch, RTL, chapter selection,
font resizing, playback and stop, rotation, back navigation, external links,
offline error/retry, restored learning position, and accessibility.
Build/lint checks alone are not a device test. No offline book is bundled.

This version requests only INTERNET; it does not add analytics or advertising SDKs.
Google Play data declarations still need to describe the live website and its servers.

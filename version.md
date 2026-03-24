# App Versioning Guide

## 1. Why version your Flutter app
- tracks releases and fixes
- easy rollback and debugging
- required by app stores (Android / iOS) and CI/CD
- helps team communication (changelog, milestones)

## 2. Where to set it
- Android: `android/app/build.gradle.kts`
  - `versionCode` (int, must increase for each Play Store submission)
  - `versionName` (string, e.g. "1.0.0")
- iOS: `ios/Runner.xcodeproj/project.pbxproj` or `ios/Runner/Info.plist`
  - `CFBundleShortVersionString` (e.g. "1.0.0")
  - `CFBundleVersion` (build number, increment each upload)
- Flutter: `pubspec.yaml`
  - `version: 1.0.0+1` (syntax is `<semver>+<build>`)

## 3. Best practice workflow
1. Bump semantic version when adding features or bugfixes:
   - patch for bugfix: 1.0.0 -> 1.0.1
     - `1.0.0`: initial stable release. no API-breaking changes.
     - `1.0.1`: patch update (bug fix or small correction) with backward-compatible behavior.
   - minor for new features: 1.0.0 -> 1.1.0
     - `1.1.0`: added functionality in a backward-compatible way (new features, enhancements, non-breaking API additions).
   - major for breaking changes: 1.0.0 -> 2.0.0
     - `2.0.0`: introduced incompatible API changes or significant redesign requiring users to adjust call sites.
2. Increment build number for every store publish (`+1` in Flutter, `versionCode` in Android, `CFBundleVersion` in iOS).
3. Keep version in sync:
   - set `pubspec.yaml` and update platform values
   - use scripts or CI to avoid mismatch
4. Tag releases in git (e.g., `v1.0.0`) and add changelog notes.

## 4. Quick command reference
- Run: `flutter pub get` after changing `pubspec.yaml`
- Check current app version in app: `package_info_plus` package
- Useful script: `flutter build apk --build-name=1.0.1 --build-number=2`

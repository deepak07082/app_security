# Changelog

All notable changes to this package are listed here, newest first.

## 2.0.1 - 2026-12-30

### Fixed

* iOS: CocoaPods builds failed with `Module 'app_security' not found`. The
  podspec still pointed at the old `Classes` folder, which 2.0.0 removed.
* iOS: the privacy manifest (`PrivacyInfo.xcprivacy`) is now included in
  CocoaPods builds.

## 2.0.0 - 2026-06-15

The Dart API has not changed.

### Breaking

* Requires Flutter 3.38.0 or newer.
* iOS: the minimum version is now iOS 15, up from iOS 12.
* Android: requires Java 17.

### Added

* iOS: Swift Package Manager support.

### Changed

* Android: updated to compile SDK 36, Android Gradle Plugin 9.2.0 and
  Kotlin 2.4.0.

### Known issue

* iOS: builds that use CocoaPods fail. Use 2.0.1 instead.

## 1.0.7 - 2025-08-20

### Fixed

* iOS: calls failed because the native code was never registered.

## 1.0.6 - 2025-08-13

### Fixed

* iOS: `addFlags` and `clearFlags` did not match the plugin interface, which
  broke the iOS build.

## 1.0.5 - 2025-07-22

### Fixed

* Android: `addFlags` and `clearFlags` had no effect because the plugin did not
  have the current activity.
* Android: `isClonedApp`, `addFlags` and `clearFlags` now return `false` instead
  of throwing when something goes wrong.

### Changed

* Updated the example app.

## 1.0.4 - 2025-07-22

### Added

* Android: `addFlags` and `clearFlags` to set and remove window flags, such as
  blocking screenshots.
* `WindowFlags`, with the flag values to use.

## 1.0.3 - 2025-07-21

### Added

* Android: `openDeveloperSettings` opens the developer options page. It returns
  `false` on iOS.

## 1.0.2 - 2025-07-18

### Fixed

* Android: added the missing internet, network state and Wi-Fi state
  permissions.

## 1.0.1 - 2025-07-18

First release.

* Root and jailbreak detection.
* VPN, emulator and developer mode checks.
* Unsafe environment and cloned app checks.
* Install source checks, including TestFlight.
* Device ID, and IMEI on Android 9 and older.

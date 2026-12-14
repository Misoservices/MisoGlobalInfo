# Changelog

## Unreleased

## 1.1.1 (2026-12-13)

- `OS.uuid` no longer remembers a failed lookup (it retries on the next read) and no longer force-casts or reads `UIDevice` through key-value coding.
- README: version history without internal ticket numbers.

## 1.1.0 (2026-12-07)

- Requires a Swift 6.2 toolchain (Xcode 26 or later): `swift-tools-version` 6.2 (was 5.6), Swift 6 language mode,
  warnings as errors. The public API keeps its isolation (no `MainActor` default).
- Doc comments for every public symbol; unit tests for the argument parsing, the device families and the OS version.
- `GlobalInfo.HW.Family` is now `Sendable`.
- `OS.majorVersion`, `minorVersion` and `patchVersion` now come from `ProcessInfo` on every platform (before, from
  `UIDevice` or `WKInterfaceDevice` outside macOS). Values can differ under Mac Catalyst and for iOS apps on a Mac.
- `Logger.logAppContextOnce()` is thread-safe.
- Fixed: `App.argumentValue` crashed when there was no launch argument (`hasArgument` too with an empty override).
- Fixed: `Logger.logAppContext()` redacted the build architecture.
- Fixed: `Logger(file:)` fell back to the category "No filename" when the file name contained a space.

## 1.0.8 (2026-06-14)

- Updated code to work for Xcode 27.

Earlier versions: see "Version History" in README.md.

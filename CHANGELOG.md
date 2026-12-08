# Changelog

## Unreleased

- Onboarded to the tools family: Swift 6 language mode, swift-tools-version 6.2 (was 5.6), warnings as errors, doc comments and unit tests for every public symbol, CLAUDE.md. No MainActor default isolation, which would change the public API isolation. `GlobalInfo.HW.Family` is now `Sendable`. `OS.majorVersion`, `minorVersion` and `patchVersion` come from `ProcessInfo` on every platform (Mac Catalyst now reports the macOS patch number). `Logger.logAppContextOnce()` is thread-safe (MCK-0474)
- Fixed: `App.argumentValue` crashed when there was no launch argument (`hasArgument` too with an empty override), and `Logger.logAppContext()` redacted the build architecture (MCK-0474)
- Fixed: `Logger(file:)` fell back to the category "No filename" when the file name contained a space

## 1.0.8 (2026-06-14)

- Updated code to work for Xcode 27.

Earlier versions: see "Version History" in README.md.

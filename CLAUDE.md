# CLAUDE.md

Notes for an AI agent working in MisoGlobalInfo. This repository is public: write nothing here (code, comments,
CHANGELOG, commit messages) that names private repositories, unreleased apps, internal processes, request ids or local
paths.

- Check: `swift build` and `swift test` (macOS), and an iOS Simulator build with `xcodebuild`.
- Swift 6 language mode and warnings as errors, but no `MainActor` default isolation: it would change the isolation of
  the public API. No platform list in `Package.swift`, so the toolchain's minimums apply.
- Semantic versioning; consumers pin tags. Changes are additive; a source-breaking change needs a major version.
- Every user-visible change adds a line under `## Unreleased` in CHANGELOG.md, written for an outside reader.

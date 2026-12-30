# AGENTS.md

Shared guidance for all coding agents working in this repository. Put project-wide instructions here; `CLAUDE.md` and `GEMINI.md` are only for tool-specific ones.

## Commands

```sh
flutter pub get
flutter run -d macos                  # or another device id from `flutter devices`
flutter analyze
flutter test
flutter test test/widget_test.dart    # one file
flutter test --plain-name 'Counter increments smoke test'   # one test by name
flutter build macos                   # or apk, ios, linux, windows
```

## Git hooks and CI

Set up once per clone (macOS):

```sh
brew install lefthook gitleaks
lefthook install
```

- `pre-commit` formats staged Dart files and stages the result, then runs `flutter analyze`, `gitleaks` and `tool/check_files.sh` (conflict markers, files over 1 MB).
- `commit-msg` runs `tool/check_commit_msg.sh`, which enforces the types, the 50 character limit and the missing period. Scope is optional.
- CI (`.github/workflows/ci.yml`) repeats these checks and adds `flutter test`, `dependency_validator` and `flutter pub get --enforce-lockfile`.
- `main` only accepts pull requests with passing checks, merged by rebase, so every commit must pass on its own.
- CI pins the Flutter version. Change it in the workflow when upgrading Flutter.

## Current state

The app is still the unmodified Flutter counter template: all Dart code is in `lib/main.dart`, with one widget test. No state management, routing or persistence approach has been chosen yet. The Android application ID is `app.pomatotimer.pomato`.

Platforms: Android, iOS, macOS, Linux and Windows. Web is not set up (there is no `web/` directory).

## Conventions that differ from older Flutter code

- Material widgets come from the `material_ui` package. Import `package:material_ui/material_ui.dart`, not `package:flutter/material.dart`, in both app code and tests.
- The code uses Dart dot shorthands (`mainAxisAlignment: .center`, `colorScheme: .fromSeed(...)`). The SDK constraint is Dart `^3.14.4`.

## Git Commit Convention

Always follow the Conventional Commits 1.0.0 specification:

- Format: `<type>(<scope>): <description>`
- Allowed types: feat, fix, docs, style, refactor, perf, test, build, ci, chore.
- The description must be in the imperative mood, in English, a maximum of 50 characters long, and without a period at the end.
- In the body, explain "why" the change was made, rather than "what" was changed.

## Agent skills

### Issue tracker

Issues and specs live as GitHub issues in `rafalmp/pomato`, managed with the `gh` CLI. See `docs/agents/issue-tracker.md`.

### Triage labels

The five default labels: `needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human`, `wontfix`. See `docs/agents/triage-labels.md`.

### Domain docs

Single-context: `GLOSSARY.md` and `docs/adr/` at the repo root. See `docs/agents/domain.md`.

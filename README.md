# Enclave

[![Android CI](https://github.com/abhaydr/Enclave/actions/workflows/android-ci.yml/badge.svg)](https://github.com/abhaydr/Enclave/actions/workflows/android-ci.yml)
![Platform](https://img.shields.io/badge/platform-Android-green)
![Language](https://img.shields.io/badge/language-Java%20%7C%20Kotlin-blue)
![License](https://img.shields.io/badge/license-GPLv3-informational)

> **Why this fork was created:** Upstream Haven bundled a home launcher into the Work Profile app. Enclave was created to keep things strictly focused on **Work Profile isolation**—small codebase, minimal permissions, and clear security boundaries.
>
> **Goals:**
> - Keep Enclave strictly focused on **Work Profile isolation** (`app.abhaydr.enclave`).
> - Stay up to date with current Android SDK targets, dependencies, and security hardening.
> - Progressively modernize the UI with declarative Jetpack Compose and Material 3 Expressive design tokens.
> - Remain independently installable side-by-side with other Work Profile managers.

<p align="center">
  <img src="docs/images/enclave-icon.png" alt="Enclave app icon" width="128" />
</p>

Enclave is a Free and Open-Source Android Work Profile isolation app in the Haven / Shelter / Island lineage. It lets you install, clone, freeze, and run apps inside a managed Work Profile so they stay separate from your personal profile.

Website: https://abhaydr.github.io/Enclave/

## Features

- Install apps inside a managed Work Profile for isolation
- Clone compatible apps between the personal profile and the Work Profile
- Freeze apps inside the Work Profile to prevent background activity
- Create shortcuts for unfreezing, launching, and batch-freezing apps
- Shuttle files across profiles through Android's Documents UI (File Shuttle)
- Optionally pick individual files from the other profile through Android's system pickers
- Edit apps' manifest-declared managed restrictions in the Work Profile
- Allow Work Profile widgets in the personal profile and compatible cross-profile interactions
- Minimal Work Profile permission footprint (no `INTERNET` permission)

## Architecture Snapshot

- **Android Device Policy APIs** own Work Profile provisioning and profile state.
- **Core services & IPC** (`HavenService`, `FreezeService`, `FileShuttleService`, `KillerService`, and signature-protected `INTERNAL_PROFILE_IPC` / `DummyActivity`) coordinate cloning, freezing, shortcuts, and cross-profile file handoff.
- **Package identity (`app.abhaydr.enclave`)** isolates Enclave's signature permissions, intent actions, and `FileProvider`/`DocumentsProvider` authorities (`.files`, `.documents`) from other Work Profile managers.

## Screenshots

Screenshots for Enclave will be added soon.

## Build

Requirements:

- JDK 17
- Android SDK Platform 37
- Android Build Tools 37.0.0 or newer

Commands:

```bash
./gradlew assembleDebug
./gradlew lintDebug
./gradlew testDebugUnitTest
./gradlew assembleDebugAndroidTest
```

On Windows, use `gradlew.bat` instead of `./gradlew`.

## Important Notes

- Enclave depends on Android's Work Profile and Device Policy APIs. Vendor ROMs that break or heavily customize Work Profiles may not work correctly.
- Because Enclave uses `app.abhaydr.enclave`, it installs side-by-side and does not inherit data, profile ownership, shortcuts, or permissions from other Work Profile managers.
- App discovery across profiles requires `QUERY_ALL_PACKAGES`. File Shuttle accesses shared storage paths directly and requires `MANAGE_EXTERNAL_STORAGE`. Both permissions are restricted on Google Play and require policy eligibility review if distributed there.
- To uninstall Enclave after provisioning, remove the Work Profile in Android Settings first, then uninstall the app normally.

## Source and Issues

- Source: https://github.com/abhaydr/Enclave
- Issues: https://github.com/abhaydr/Enclave/issues
- Website: https://abhaydr.github.io/Enclave/

## License

Enclave is licensed under the GNU General Public License v3.0. See [LICENSE](LICENSE).

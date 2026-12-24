# AGENTS.md — Enclave

Guidelines for AI coding agents and contributors working in **Enclave** (`app.abhaydr.enclave`).

## Project Overview

- **App name:** Enclave
- **Application ID / namespace:** `app.abhaydr.enclave`
- **Repository:** `https://github.com/abhaydr/Enclave`
- **Scope:** **Work Profile–only** Android isolation app (forked from Haven `0.1.5` with selective non-launcher `1.0.0` Work Profile improvements).
- **Min / Target / Compile SDK:** `minSdk = 28`, `targetSdk = 37`, `compileSdk = 37`
- **Toolchain:** AGP `9.5.2`, Gradle `9.9.2`, Kotlin `2.4.21`, Java `17`

## Strict Non-Goals (Do Not Reintroduce)

- **No home launcher** (`CATEGORY_HOME`, `HomeActivity`, app drawer, workspace, gestures, icon packs).
- **No experience-mode switcher** (`HavenExperienceMode`, `WelcomeModeActivity`).
- **No unrelated extras** (RSS feeds, weather, web search, launcher-only widgets).
- **No launcher-only permissions** (`INTERNET`, `BIND_ACCESSIBILITY_SERVICE`, `BIND_NOTIFICATION_LISTENER_SERVICE`, wallpaper, contacts/calendar search).
- **No stale package prefixes** — never reintroduce `io.github.kennethchoinfosec.haven` or `com.arcturus.haven`.

## Engineering & UI Rules

- **Material 3 Expressive tokens only:** Use theme/design tokens for colors, typography, shapes, spacing, and elevation. Never hardcode arbitrary values (`dp`, `sp`, hex colors, custom sizes) in new or refactored UI.
- **Declarative, idiomatic Compose:** Prefer Jetpack Compose patterns for new UI screens/components (and incremental migration of existing XML Views). Avoid workarounds, hacks, or duct-tape solutions.
- **Modular & state-hoisted:** Keep components small, reusable, and properly state-hoisted with unidirectional data flow (`ViewModel` + `StateFlow`).
- **Official APIs first:** Prefer standard AndroidX and platform APIs; avoid custom re-implementations when an official solution exists.
- **Android Architecture alignment:** Write clean, readable, maintainable code consistent with official Android Architecture guidance.
- **Ask when unsure:** Clarify ambiguous requirements, trade-offs, or breaking changes before implementing.

## Architecture & Security Boundaries

- **Work Profile core:** `HavenService`, `FreezeService`, `FileShuttleService`, `KillerService`, `PaymentStubService`, `HavenDeviceAdminReceiver`.
- **Cross-profile IPC:** Protected by signature-level permission `app.abhaydr.enclave.permission.INTERNAL_PROFILE_IPC` and `DummyActivity` actions (`app.abhaydr.enclave.action.*`).
- **Content providers:**
  - `FileProviderProxy` → `app.abhaydr.enclave.files`
  - `CrossProfileDocumentsProvider` → `app.abhaydr.enclave.documents`
- Keep `android:allowBackup="false"` and preserve existing IPC hardening (signature checks, action binding, timestamp validation, non-replayed intents).

## Build & Verification

Run before finishing code changes:

```bash
./gradlew testDebugUnitTest
./gradlew lintDebug
./gradlew assembleDebugAndroidTest
./gradlew assembleDebug
```

Static hygiene check:

```bash
rg "kennethchoinfosec|com\.arcturus\.haven|HavenExperienceMode|WelcomeModeActivity|HomeActivity|android\.permission\.INTERNET" app/
```

## Git & Upstream Workflow

- **Never commit secrets or signing keystores** (`release/keystore.properties`, `*.jks`, `*.keystore`).
- **Backup ref:** Local tag `upstream-1.0.0` points to upstream Haven `1.0.0` (`c5c658a`) for diffing and selective cherry-picking of Work Profile fixes only.
- **Do not push or rewrite `main`** unless explicitly asked by the user.

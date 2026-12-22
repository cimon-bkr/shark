# Shark — Dolphy Android build

This repository is prepared to build the supplied Dolphy 2.8 Android project.

## Source import required

The complete source archive is not present in this repository yet. Import the contents of
`Dolphy-2.8-Android-Bluetooth-Patch.zip` so that `settings.gradle.kts`, `gradlew`,
`app/`, and `coui/` are at the repository root. Do not upload the ZIP as the only
repository file; GitHub Actions needs the extracted project.

The supplied Android Bluetooth patch disables the unsupported BlueZ `hcitool` /
`l2ping` raw-HCI/L2CAP routines on Android. It does not make BlueZ tools available on
Android. The app should use Android's supported Bluetooth APIs for non-disruptive
discovery and diagnostics.

## Build

After importing the extracted project, push to `main` or run **Actions → Android APK
→ Run workflow**. The workflow builds `:app:assembleDebug` and uploads the APK as
the `shark-dolphy-debug-apk` artifact.

This workflow intentionally produces a debug APK only. No signing key or release
credentials are stored in this repository.

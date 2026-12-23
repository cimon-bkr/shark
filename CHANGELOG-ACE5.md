# Shark — Ace 5 fork changelog

## Native discovery and Shark branding

### Added / changed
- Renamed the Android app label and splash label to **Shark**.
- Published APK assets are named `Shark-release.apk` and `Shark-debug.apk`.
- Fixed the Bluetooth scan permission flow: when runtime permissions are granted, scanning starts without requiring the user to leave and reopen the screen.
- Keep the device list deduplicated while upgrading an entry from **Unknown** to a discovered device name when a later scan result provides one.
- Pass the selected scan result's name into diagnostics as a fallback when Android's cached remote-device name is unavailable.
- Use Android's native classic Bluetooth discovery and BLE scanning for nearby-device discovery.

### Safety scope
- Discovery is normal OS-managed inquiry/scanning. It is not a connection, pairing, jammer, or flooding operation.
- The Bluetooth diagnostics engine does not open RFCOMM sockets, initiate pairing, remove bonds, loop SDP requests, connect to GATT, send stress traffic, or execute BlueZ shell commands.
- This focused patch does not rewrite every other Bluetooth/BLE feature in the upstream app.

### Build / validation
- CI applies `patches/shark-native-discovery.patch` to the source release archive before building.
- APK compilation and Ace 5 runtime validation must be confirmed by the current Actions run; do not treat the source patch alone as proof of a working binary.
- Release APK uses the upstream Gradle debug signing configuration unless a production signing setup is added.

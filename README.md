# Shark — Android Bluetooth diagnostics fork

Shark is a mobile-first fork/build of Dolphy 2.8, prepared for the OnePlus Ace 5 (CPH2691). The Android app label and published APK are named **Shark**. The original application ID is retained so this build can update an existing installation with the same package.

## Build input

The workflow uses the patched source archive attached to the GitHub release tagged `source`, with the exact asset name `Dolphy-2.8-Ace5-Patched-Source.zip`. It applies the maintained fork patch in `patches/shark-native-discovery.patch`, then builds the Android project.

To rebuild from GitHub mobile:
1. Open **Actions → Android APK → Run workflow**.
2. Optionally enter a release tag. Leave it blank to create workflow artifacts only.
3. When the workflow succeeds, find **Shark-APKs** under the run's artifacts, or open the APK release.

## Shark changes

### Android-native Bluetooth discovery

The Bluetooth device picker uses Android's native Bluetooth APIs:
- Classic Bluetooth discovery via `BluetoothAdapter.startDiscovery()`.
- BLE scanning via `BluetoothLeScanner`.
- Runtime permission results restart the scan automatically after the user grants access.
- If a device is first found without a name and a later scan result supplies one, the list updates the device entry.
- The diagnostics view uses the selected scan name as a fallback if Android's cached remote-device name is unavailable.

Discovery is ordinary OS-managed Bluetooth inquiry/scanning. It does not pair with or connect to discovered devices.

### Read-only diagnostics

The selected-device screen reports adapter state, the device address/name when available, and bond state. It refreshes the state every five seconds.

The old Bluetooth Jammer engine was replaced on this screen. It does not:
- Open RFCOMM sockets or repeatedly write payloads.
- Initiate pairing or remove/cancel bonds.
- Loop SDP requests or repeatedly cycle inquiry.
- Connect/disconnect GATT or flood service/characteristic requests.
- Execute root shell commands or probe for BlueZ tools such as `hcitool` / `l2ping`.

Android uses its native Bluetooth stack (Fluoride); BlueZ command-line utilities are not required.

**Scope:** the Bluetooth Jammer screen is now a discovery and diagnostics screen. Other Dolphy Bluetooth/BLE modules were not all rewritten or audited as part of this focused patch; do not assume every feature elsewhere in the app is passive.

## Build and signing

GitHub Actions builds debug and release APK variants. The output files are `Shark-debug.apk` and `Shark-release.apk`. The release variant currently uses the project's Android **debug signing key**; it is for testing/sideloading, not a production signing identity. No private signing key is stored in this repository.

## Validation

The source archive was integrity-checked and the fork patch was verified against its source tree. A successful CI build and runtime testing on the OnePlus Ace 5 CPH2691 are still required before treating the APK as validated.

The project retains its upstream GNU GPL v3 license and notices.

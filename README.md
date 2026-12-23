# Shark — Dolphy 2.8 Ace 5 build

This repository is the build/release home for the Dolphy 2.8 Ace 5 Bluetooth diagnostics patch.

## Mobile-only source handoff

The upstream developer's GitHub account/repository is unavailable, so the patched source archive is the build input. The workflow now accepts that archive as an asset on a **source release**; no PC, Git, Termux, or multi-file upload is needed.

1. In the GitHub mobile app or browser, open **cimon-bkr/shark → Releases → Create a new release**.
2. Use tag `source-v2.8-ace5`.
3. Attach the patched archive named exactly `Dolphy-2.8-Ace5-Patched-Source.zip`.
4. Publish the release. This starts the Android build automatically. The workflow extracts the `Dolphy-App/` project from the ZIP and builds both APK variants.
5. The finished APK is published separately as release `v2.8-ace5`; the source release does not trigger a loop.

The source ZIP must be the patched archive, not the untouched upstream archive.

## Patch details

The Bluetooth Jammer screen was converted into read-only Android Bluetooth diagnostics.

**Now reports**
- Whether Android exposes a Bluetooth adapter and whether it is enabled.
- Selected device name/address when available.
- Current bond state: bonded, pairing in progress, or not bonded.
- Permission/adapter limitations when Android prevents a read.
- Device/bond state refresh every five seconds while the screen is open.

**Removed from this screen**
- 24 parallel RFCOMM connection loops and repeated payload writes.
- Automatic pairing requests and bond cancellation/removal.
- Repeated SDP UUID fetches and Bluetooth discovery start/stop cycling.
- Repeated GATT connect/disconnect, service discovery and characteristic reads.
- Root shell probing for BlueZ binaries and `l2ping` / `hcitool` command execution.
- Attack counters, worker jobs, socket tracking and stop-time bond manipulation.

The engine no longer opens RFCOMM sockets, initiates pairing, removes bonds, performs service discovery, connects to GATT, sends Bluetooth packets, or executes shell commands. It uses Android's native Bluetooth framework (Fluoride) for passive state reads. Root, kernel, firmware, bootloader and root-manager components are not modified.

The catalogue and screen wording now say **Bluetooth diagnostics**, not **Bluetooth Jammer**. Other Dolphy modules were not rewritten; this patch does not imply that every other Bluetooth/BLE feature in the app is passive.

## Build and release

Once the extracted source is imported:
1. Push the project to `main` to run the APK build.
2. Open **Actions → Android APK → Run workflow**.
3. Enter a release tag such as `v2.8-ace5` to publish a GitHub Release, or leave it blank to build workflow artifacts only.

The workflow builds both debug and release variants. The release variant currently uses the project's Android **debug signing key**. It is suitable for testing/sideloading, not a production signing identity. No private signing key is stored in this repository.

## Validation status

The source patch and ZIP archive were prepared and archive integrity was checked. The local environment could not download Gradle because outbound network access to `services.gradle.org` is unavailable. No APK has been compiled, installed, runtime-tested on the OnePlus Ace 5 CPH2691, or released yet. CI will be the first full build after the source import.

See `CHANGELOG-ACE5.md` for the focused change log. The source retains its GNU GPL v3 license and upstream notices.

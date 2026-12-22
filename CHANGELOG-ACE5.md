# Dolphy 2.8 Ace 5 patch — changelog

## 2.8-ace5 (unreleased)

### Changed
- Replaced the Bluetooth Jammer engine with read-only Android Bluetooth diagnostics.
- Reports adapter availability/enabled state, selected device name/address, and bond state.
- Refreshes state every five seconds; cancels the diagnostic coroutine when stopped.
- Renamed the module and UI to Bluetooth diagnostics.

### Removed from this screen
- 24 parallel RFCOMM loops and repeated data writes.
- Automatic pairing, bond cancellation, and bond removal.
- SDP request loops and Bluetooth inquiry cycling.
- GATT connect/disconnect churn, service discovery, and characteristic read loops.
- Root/BlueZ binary probing and `l2ping` / `hcitool` execution.

### Compatibility and validation
- Uses Android's native Bluetooth framework; no BlueZ tools required.
- No kernel, firmware, bootloader, or root-manager changes.
- Source archive integrity checked. APK compilation and Ace 5 runtime validation are pending; no binary has been released yet.

# Shark Bluetooth Tools — command-availability module

This Magisk / KernelSU module places the following command names in `/system/bin`:

- `hcitool`
- `bluetoothctl`
- `btmgmt`

## Important limitation

These are **compatibility stubs, not the upstream BlueZ programs**. They satisfy simple executable-presence checks (`command -v`) and provide truthful help/version output. Operational commands return an explicit unsupported error.

Stock Android uses the Fluoride Bluetooth stack. It does not normally provide the Linux BlueZ HCI management interface, the `bluetoothd` daemon, or the `org.bluez` D-Bus service. Copying Linux BlueZ binaries into Android would not make those interfaces appear and may result in linker errors.

This module does not replace Android Bluetooth components, start a daemon, change SELinux policy, or modify kernel settings.

## Install

Flash the ZIP from Magisk or KernelSU's module installer, then reboot. Verify as root or in a shell:

```sh
command -v hcitool
command -v bluetoothctl
command -v btmgmt
```

The commands should resolve to `/system/bin`. Running actual BlueZ operations is not supported by these stubs.

## Remove

Disable or uninstall **Shark Bluetooth Tools** from the manager and reboot.

## License

The scripts in this module are original compatibility wrappers. They are not BlueZ and do not include BlueZ code.

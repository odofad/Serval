# Serval ISO

Custom ISO based on Ubuntu Server 26.04 that installs the Serval session.

## Kernel choice

The ISO offers two boot menu entries:

- **Serval – HWE/desktop kernel** — uses `kernel.flavor: hwe` and enables OEM packages. Recommended for management machines and Magvault clients (better hardware/GPU support).
- **Serval – Server kernel** — uses `kernel.flavor: generic` and skips OEM packages. For machines that should stay on the GA track.

Both install the same Serval packages and configs. The only difference is the kernel track and OEM handling.

## Files

- `autoinstall-hwe.yaml` — user-data for the HWE track
- `autoinstall-generic.yaml` — user-data for the generic track

## Building the ISO

1. Start from the official Ubuntu Server 26.04 live ISO.
2. Copy the contents.
3. Place the chosen autoinstall file as `autoinstall/user-data` (and an empty `meta-data`).
4. Add GRUB menu entries that pass `autoinstall ds=nocloud;s=/cdrom/autoinstall/`.
5. Rebuild with `xorriso`.

Example GRUB entries to add in `boot/grub/grub.cfg`:

```
menuentry "Serval – HWE/desktop kernel" {
    set gfxpayload=keep
    linux /casper/vmlinuz autoinstall ds=nocloud\;s=/cdrom/autoinstall-hwe/ quiet ---
    initrd /casper/initrd
}

menuentry "Serval – Server kernel" {
    set gfxpayload=keep
    linux /casper/vmlinuz autoinstall ds=nocloud\;s=/cdrom/autoinstall-generic/ quiet ---
    initrd /casper/initrd
}
```

(Place the two yaml files in matching directories on the ISO, or adjust the `s=` path.)

## Notes

- Password in the yaml is a placeholder hash. Replace before building.
- Network is required during install so the PPA packages can be fetched.
- Power profiles daemon is enabled; further tunes (governor, sysctls) can be added as late-commands.

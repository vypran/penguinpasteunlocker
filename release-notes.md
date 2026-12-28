# penguinpaste efi unlocker - release notes

## v1.1.0
- removed unverified profiles: acer, alienware, dell.
- menu now lists only verified profiles: hp / omen, lenovo
  (thinkcentre / thinkstation), asus (ami dmi, older boards).
- lenovo profile uses lenovo-documented amidewin fields: `/sp` (10-char mtm),
  `/sv` (system brand id), `/ss` (8-char serial), `/cs`, `/su`, `/ca`, plus
  `/bs` and `/sm /bm /cm "LENOVO"`. thinkpad / ideapad (insyde h2o) not
  supported by this payload.
- asus profile uses `/ss /bs /cs /su` and `/sm /bm /cm
  "ASUSTeK COMPUTER INC."` for older ami aptio boards where dmi writes persist.
  menu note and readme warn that newer asus boards can revert dmi after reboot
  and that a modified bios flash is out of scope.
- hp / omen profile unchanged and re-verified in qemu/ovmf for script
  generation, shell run and chain-load.
- lenovo and asus startup.nsh generation verified in qemu/ovmf (including
  thinkcentre and thinkstation `/sv` branch, and non-ami refusal).
- unlock baseline identity allows lenovo `/sp` mtm changes by matching board
  product instead of system product.
- removed unverified profiles from the launcher menu; asus added as an
  ami-dmi older-board profile with explicit revert caveat.
- release markers updated to 1.1.0; all markers remain lowercase.

## known limits
- secure boot must be off; launcher is unsigned.
- x86_64 uefi and ami aptio firmware required.
- hard-locked boards can still refuse dmi writes; amidewin reports the error.
- newer asus boards reset dmi on boot; this tool does not flash modified bios.
- lenovo thinkpad / ideapad insyde h2o dmi is not handled by this payload.
- real-hardware dmi writes on hp/omen, lenovo and asus boards still require
  hardware testing.

## v1.0.0
- first standalone release of the locked-oem efi unlocker payload and source.
- menu listed hp / omen, acer, alienware, lenovo, dell.
- added smbios bios vendor check; non-ami firmware refused for dmi writes.
- added fat32 usb flasher script; removable usb only; wipes target drive.
- chain-loads windows boot manager from internal esp after applying.
- added unlock baseline file for `unlocked (software)` status in spoofer.

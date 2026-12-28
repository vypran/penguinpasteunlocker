# penguinpaste efi unlocker v1.1.0

a bootable x86_64 uefi dmi unlocker for supported oem / gaming motherboards.

## contents

- `usb/` - usb boot files.
- `bootx64.efi` - efi unlocker menu.
- `efi/penguin/shell.efi` - uefi shell.
- `efi/penguin/amidewin.efi` - ami dmi utility.
- `flash-usb.ps1` - usb formatting and flashing script.
- `source/launcher.c` - launcher source code.
- `source/build_efi.bat` - build script.
- `third-party-notices.txt` - third-party notices.
- `sha256sums.txt` - file checksums.

## compatibility

**requirements:**
- x86_64 uefi firmware.
- secure boot disabled.
- ami aptio firmware for dmi editing.

**supported profiles:**

- **hp / omen** - ami dmi profile.
- **lenovo** - thinkcentre and thinkstation only.
- **asus** - older ami-based motherboards.

other manufacturers and unsupported firmware are not included.

**important limitations:**
- some motherboards may reject dmi changes.
- newer asus firmware may revert changes after reboot.
- lenovo thinkpad and ideapad are not supported.
- real-hardware compatibility may vary.

## flashing a usb

**warning:** flashing formats the selected usb drive as fat32 and erases its contents.

### option 1 - powershell

run powershell as administrator:

```powershell
powershell -executionpolicy bypass -file flash-usb.ps1 -driveletter e
```

### option 2 - manual

1. format a usb drive as fat32.
2. use an mbr partition layout.
3. copy everything inside `usb/` to the usb root.
4. verify that `efi/boot/bootx64.efi` exists.

## booting and using

1. restart the computer.
2. open the motherboard's boot menu.
3. select the usb's uefi boot entry.
4. the penguinpaste efi unlocker menu will appear.
5. select a supported motherboard profile.
6. press enter to apply the selected profile and continue booting.
7. press esc to skip changes and continue booting.

the launcher checks the bios vendor before allowing dmi editing.

if windows boot manager cannot be found, an error message will appear.

## source build

**requirements:**
- mingw-w64.
- x86_64 gcc.
- linker (`ld`).

build using:

```bat
cd source
build_efi.bat penguin_bootx64.efi
```

the resulting file is a pe32+ uefi application.

## references

- lenovo documentation: https://support.lenovo.com/us/en/solutions/ht501039
- lenovo thinkcentre bios documentation: https://download.lenovo.com/pccbbs/thinkcentre_bios/s03jy71usa.html
- asus dmi reference: https://rog-forum.asus.com/t5/amd-800-series/rog-strix-x870e-e-gaming-wifi-is-recognized-as-a-lenovo/td-p/1132059
- stone computers asus dmi guide: https://kb.stonegroup.co.uk/how-to-change-the-dmi-information-a-stone-asus-based-system_357.html

## release markers

- `penguinpaste-efi-unlocker`
- `release=1.1.0`
- `compatibility=ami-dmi-oem-profiles`
- `profiles=hp/omen,lenovo,asus`
- `penguinpaste-efi-unlocker-build`
- `penguinpaste-efi-unlocker-flasher-script`
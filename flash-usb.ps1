# marker: penguinpaste-efi-unlocker-flasher-script
# marker: release=1.1.0
# marker: fat32-format=removable-usb-only
# marker: all-lowercase-markers
#
# formats a removable usb drive as fat32 and writes the efi unlocker payload.
# run from an elevated powershell:
#   powershell -executionpolicy bypass -file flash-usb.ps1 -driveletter e
param(
    [parameter(mandatory = $true)]
    [validatepattern('^[a-zA-Z]$')]
    [string]$driveletter
)

$erroractionpreference = 'stop'
$drive = "$($driveletter.toupper()):"
$root = split-path -parent $myinvocation.mycommand.path
$usb = join-path $root 'usb'

$identity = [security.principal.windowsidentity]::getcurrent()
$principal = new-object security.principal.windowsprincipal($identity)
if (-not $principal.isinrole([security.principal.windowsbuiltinrole]::administrator)) {
    throw 'run this script as administrator'
}
if (-not (test-path (join-path $usb 'efi\boot\bootx64.efi'))) {
    throw 'usb payload folder is missing next to this script'
}

$disk = get-ciminstance win32_logicaldisk -filter "deviceid='$drive'" -erroraction stop
if (-not $disk) { throw "drive $drive not found" }
if ($disk.drivetype -ne 2) { throw "drive $drive is not a removable usb drive; refusing to format" }

# record the current machine dmi baseline so the spoofer ui can show
# "unlocked (software)" after the efi payload rewrites the board serials/uuid.
try {
    $statedir = 'c:\penguinpaste\spoofer'
    new-item -itemtype directory -force $statedir | out-null
    $state = join-path $statedir 'efi_unlock_state.ini'
    if (-not (test-path $state)) {
        $bb = get-ciminstance win32_baseboard
        $cs = get-ciminstance win32_computersystem
        $csp = get-ciminstance win32_computersystemproduct
        $bios = get-ciminstance win32_bios
        $enc = get-ciminstance win32_systemenclosure | select-object -first 1
        $lines = @(
            'active=1',
            "board_vendor=$($bb.manufacturer)",
            "board_product=$($bb.product)",
            "system_vendor=$($cs.manufacturer)",
            "system_product=$($csp.name)",
            "board_serial=$($bb.serialnumber)",
            "system_serial=$($bios.serialnumber)",
            "chassis_serial=$($enc.serialnumber)",
            "system_uuid=$($csp.uuid)"
        )
        set-content -path $state -value $lines -encoding ascii
    }
} catch {
    write-warning "could not write unlock baseline: $($_.exception.message)"
}

write-host "formatting $drive as fat32 (this wipes the usb)..."
& format.com $drive /fs:fat32 /q /y /v:penguin
if ($lastexitcode -ne 0) { throw "fat32 format failed (exit $lastexitcode)" }
start-sleep -seconds 2

write-host "copying unlocker payload to $drive..."
copy-item -path (join-path $usb '*') -destination "$drive\" -recurse -force
write-host "done: efi unlocker flashed to $drive (boot from this usb, secure boot off)"

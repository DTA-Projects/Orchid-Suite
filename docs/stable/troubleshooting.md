# Orchid Suite 2.2 — troubleshooting

[Introduction](../../README.md) · [Installation](README.md) · [Layouts](layouts.md) · [Customization](customization.md)

Start with the simplest check. You do not need to reinstall the suite or change system security settings to diagnose a missing widget.

| Symptom | First check |
| --- | --- |
| Setup does not open or skins are missing | Confirm the installed `OrchidSuite` folder is directly under the Rainmeter Skins folder; use Refresh all and load Setup manually. |
| Widgets overlap or cover the taskbar | Move Setup completely onto the intended display and reapply with taskbar and resolution on Auto. See [placement](layouts.md#taskbar-and-sizing). |
| Playback controls or artwork are missing | Check whether the player publishes a Windows media session. Seeking depends on the application. |
| No temperature reading | Start the supported monitoring source if desired, enable its sensors and check the helper section below. |
| Weather is blank | Weather starts disabled. Confirm the optional settings and network access only if you enabled it. |
| Settings are not saved | Review pending changes and choose Apply + refresh all. Avoid editing the settings file and dashboard at the same time. |

## Entertainment setup

Mixer and Hardware launch local Windows PowerShell helpers. Mixer compiles the C# source locally. Review [Mixer.ps1](../../OrchidSuite/Mixer/Mixer.ps1), [OrchidCore.cs](../../OrchidSuite/Mixer/OrchidCore.cs) and [Sensors.ps1](../../OrchidSuite/Hardware/Sensors.ps1) before loading.

### Troubleshoot the hardware reader and mixer

Skip this section if both widgets work or you only use Work or Compact Work.

If **READER OFFLINE** or **NO FILE / RUN 1** persists for more than 10 seconds after loading, check whether Windows marked the extracted scripts as internet downloads. Under [RemoteSigned](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_execution_policies/), that mark can block unsigned scripts. The messages alone do not prove a block.

**1. Check the installed files.** Open Windows PowerShell 5.1 as your usual user. If you use a custom Skins directory, set `$root` to the full path of your installed OrchidSuite folder.

```powershell
$root = Join-Path ([Environment]::GetFolderPath('MyDocuments')) 'Rainmeter\Skins\OrchidSuite'
Get-ExecutionPolicy
Get-ExecutionPolicy -List
foreach ($file in 'Hardware\Sensors.ps1', 'Mixer\Mixer.ps1') {
    Get-Item -LiteralPath (Join-Path $root $file) -Stream * |
        Select-Object FileName, Stream
}
```

If a file is missing, check the installation path and folder nesting first. If neither script has a `Zone.Identifier` stream, skip unblocking. If the effective policy is not `RemoteSigned`, check the policy with your administrator. Keep the existing execution policy in place.

**2. Verify before unblocking.** Review the three source files linked above. If you trust them and found a download marker under `RemoteSigned`, run this in the same window. It checks all three SHA-256 hashes before removing the download mark from either script. The hashes apply to both universal downloads. If verification fails, stop and check the downloaded version and source.

```powershell
& {
    $ErrorActionPreference = 'Stop'
    $expected = @{
        'Hardware\Sensors.ps1' = 'F064E066FE4C7538F4EF61B068000F32B2204CDFE3AA95B0A6B27E9E70D95B5C'
        'Mixer\Mixer.ps1'      = '874E117DC3A3563D5053A25C9753721FD1E69BA44509B505A28B3C1B045AA2E9'
        'Mixer\OrchidCore.cs'  = 'E3360A712D2A08D70E4D954CCE9BD844A458FEAE9C8420B61CCDA3B82370375C'
    }
    foreach ($file in $expected.Keys) {
        $path = Join-Path $root $file
        if ((Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash -ne $expected[$file]) {
            throw "Hash mismatch for $file. No files were unblocked."
        }
    }
    Unblock-File -LiteralPath (Join-Path $root 'Hardware\Sensors.ps1')
    Unblock-File -LiteralPath (Join-Path $root 'Mixer\Mixer.ps1')
}
```

[Unblock-File](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.utility/unblock-file?view=powershell-5.1) targets just the two scripts here. You do not need to unblock the entire ZIP or bypass PowerShell policy.

**3. Confirm recovery.** In Rainmeter, choose **Refresh all**. With both panels loaded, wait 10 seconds and run the following in the same window.

```powershell
Get-Item -LiteralPath (Join-Path $root 'Hardware\OrchidReadings.txt'),
                      (Join-Path $root 'Mixer\Levels.txt') |
    Select-Object Name, LastWriteTime
```

Both files should have recent timestamps. If either is missing or stale, check **Rainmeter > About > Log** for launch errors. If the hardware panel says **WAITING FOR AB**, the reader is running. Start MSI Afterburner and enable CPU and GPU usage and temperature monitoring.

## Reporting an issue

Open **Rainmeter → About → Log** and record the selected layout, Rainmeter version, display resolution/scaling, affected widget and steps to reproduce. Remove local paths, locations, private shortcut destinations, helper state and identifying information from logs or screenshots before sharing. Keep the installed settings backup available for recovery.

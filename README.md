# Orchid Suite

Orchid Suite is a Windows 11 dashboard for Rainmeter 5. Choose a home layout for media and chat or a work layout for three windows and a horizontal strip of tools. All three editions support the same settings and color themes. The original SideStage folder names keep existing Rainmeter paths working.

## Download and install

Install [Rainmeter 5](https://www.rainmeter.net/). [PowerToys](https://github.com/microsoft/PowerToys) is optional for window snapping. **Already using Orchid Suite?** [Read the upgrade steps](#upgrade-from-earlier-versions) before installing.

| Edition | Rainmeter installer | Manual download | Skin folder |
|---|---|---|---|
| Home 1080p (1920 x 1080) | [Install .rmskin](https://github.com/DTA-Projects/Orchid-Suite/raw/refs/heads/main/downloads/SideStageOrchid.rmskin) | [Manual ZIP](https://github.com/DTA-Projects/Orchid-Suite/raw/refs/heads/main/downloads/SideStageOrchid.zip) | [SideStageOrchid](SideStageOrchid) |
| Home 4K (3840 x 2160) | [Install .rmskin](https://github.com/DTA-Projects/Orchid-Suite/raw/refs/heads/main/downloads/SideStageOrchid4k.rmskin) | [Manual ZIP](https://github.com/DTA-Projects/Orchid-Suite/raw/refs/heads/main/downloads/SideStageOrchid4k.zip) | [SideStageOrchid4k](SideStageOrchid4k) |
| Work 4K (150% scaling) | [Install .rmskin](https://github.com/DTA-Projects/Orchid-Suite/raw/refs/heads/main/downloads/SideStageOrchidWork.rmskin) | [Manual ZIP](https://github.com/DTA-Projects/Orchid-Suite/raw/refs/heads/main/downloads/SideStageOrchidWork.zip) | [SideStageOrchidWork](SideStageOrchidWork) |

1. Choose one edition. For Home, [review the PowerShell helpers](#entertainment-setup) before loading widgets.
2. Double-click the downloaded `.rmskin`, leave the included skin and load option selected, then click **Install**. Only the setup panel opens automatically.
3. Follow the [1080p](#1080p-setup), [4K](#4k-setup) or [Work](#work-setup) instructions below. If setup is already open, skip loading it again. If a Home reader stays offline, see [Windows download checks](#troubleshoot-the-hardware-reader-and-mixer).

**Manual ZIP install.** Drag the single folder inside the ZIP into `Documents\Rainmeter\Skins` or your custom Skins folder. Choose **Refresh all** in Rainmeter, expand your edition and load **Setup > Setup.ini**. Check for accidental nesting. The 1080p setup path ends in `Skins\SideStageOrchid\Setup\Setup.ini`.

## Settings and themes

### Settings dashboard

Click **Settings dashboard** in Setup, right-click a widget and select **Orchid Suite dashboard**, or load **Settings > Settings.ini** in Rainmeter 5. This uses built-in TextEdit fields and Lua. Work needs no PowerShell for the dashboard.

| Tab | Controls |
|---|---|
| General | Theme, tooltips, weather, city, coordinates and drive |
| Home controls | Football teams, three mixer apps, games, automatic detection and focus minutes |
| Home links | Six labels and destinations for the Quick Links strip |
| Work links | Six labels and destinations for the Desk panel |

Click a theme or switch, or edit a field and press **Enter**. Moving focus away also stages edits. Review the pending count, then click **Apply + refresh all**. This writes changed keys to the active settings file and refreshes all Rainmeter skins, which can reset running timers. **Discard** reloads the last saved settings. Closing with **X** drops pending edits. Changing a Home option in Work affects Home only if the two editions share a file.

Use **Open config** or right-click a widget and choose **Edit Orchid Suite settings** for direct editing in Notepad. Avoid editing in two places at once. Use the file for special characters such as URL fragments containing a number sign. Save manual changes and choose **Refresh all** in Rainmeter. The default path is `@Resources\Settings.inc` inside the installed edition.

| Theme setting | Rainmeter colors |
|---|---|
| `Theme=Orchid` | Deep plum, pink and peach (default) |
| `Theme=Dark` | Near-black panels, charcoal controls, gray highlights and off-white text |
| `Theme=Glacier` | Midnight blue, cyan and ice blue |
| `Theme=Ember` | Dark brown, copper and amber |

To use the grayscale palette, set `Theme=Dark`, save and choose **Refresh all**. Existing installs need the new `@Resources\Themes\Dark.inc` file in each edition that uses this setting. The Firefox theme and the two local browser tools keep their own colors. To build a custom palette, copy an existing file under `@Resources\Themes`, rename it, edit the RGB values and set `Theme` to its name without `.inc`.

| Setting | What to enter |
|---|---|
| `City`, `Latitude`, `Longitude` | Enter a city label and decimal coordinates, then set `WeatherOff=0` to enable Fahrenheit weather. Weather starts off. When enabled, Open-Meteo receives those coordinates every 15 minutes. |
| `DriveLetter` | A volume such as `C:` for storage and system readings |
| `NFLTeams`, `CollegeTeams` | [ESPN codes](#choose-your-football-teams) separated by spaces. Both lists start empty. |
| `HomeLabel1` through `HomeLabel6`, `HomeLink1` through `HomeLink6` | Home shortcut labels and destinations. All six slots accept the same [destination types](#quick-links). |
| `Label1` through `Label6`, `Link1` through `Link6` | Work shortcut labels and destinations |
| `FocusMinutes` | Initial focus duration in whole minutes, 1 through 999 |
| `MixerApp1`, `MixerApp2`, `MixerApp3` | Three distinct audio process names, such as `spotify`, `discord` and `firefox`. Omit paths. Use letters, digits, dots, underscores or hyphens. Master and Game are reserved. |
| `GameApps`, `AutoDetectGames` | Comma-separated process names. Set automatic detection to `0` for listed games only or `1` to also detect full-screen games. |

Use trusted shortcut destinations only. Keep personal settings outside the public repository. The same settings format works in all editions. Only the widgets you load use their corresponding options.

### Show or hide tooltips

Tooltips are on by default. In the active settings file under `[Variables]`, set `HideTooltips=1` to hide them or `HideTooltips=0` to show them. Leave `ToolTipHidden=#HideTooltips#` under `[Rainmeter]` unchanged. Save and choose **Refresh all**. Both strips and all other widgets using this file follow the same preference.

### Quick links

All six buttons in each edition work the same way. Right-click a widget, choose **Edit Orchid Suite settings**, and change the label and destination with the same number. Use `HomeLabel1` and `HomeLink1` through 6 for home, or `Label1` and `Link1` through 6 for Work. Save and **Refresh all**. The existing ChatGPT shortcut works in any slot.

| Destination | Example setting |
|---|---|
| Website | `HomeLink1=https://github.com/` |
| Desktop program | `HomeLink2=C:\Program Files\Mozilla Firefox\firefox.exe` |
| Folder | `HomeLink3=C:\Windows` |
| Registered URI | `HomeLink4=spotify:` |
| Packaged Windows app | `HomeLink5=OpenAI.Codex_2p2nqsd0c76g0!App` |
| Start menu shortcut | `HomeLink6=shell:AppsFolder\OpenAI.Codex_2p2nqsd0c76g0!App` |

Use a full local or UNC path for a file, folder or Windows shortcut. Spaces are fine. Leave a destination blank to disable the button. For programs with command-line arguments, point to a trusted `.lnk` shortcut instead. Embedded double quotes, square brackets and control characters are rejected. Use URL encoding for literal brackets in web addresses.

For Windows apps, run `Get-StartApps -Name "*ChatGPT*"` in PowerShell and substitute the name of your app. Paste the AppID directly for packaged IDs like `PackageFamily!App`. For other Start menu IDs, put `appid:` before the ID. Windows must have the app or URI handler installed.

When updating just the shortcut buttons, copy both `@Resources\QuickLinks.lua` and your edition's `Strips\QuickLinks.ini` or `Desk\Desk.ini`. Keep your existing `Settings.inc` and refresh.

### Share a file across installations on one PC

Each download works on its own. To share settings, copy one complete `Settings.inc` to `Skins\OrchidSuite.inc`. In each participating edition's `@Resources\Source.inc`, change the existing line to `SuiteSettings=#SKINSPATH#OrchidSuite.inc`. Refresh all. **Edit settings** now opens the shared file. To return to independent settings, restore `SuiteSettings=#@#Settings.inc`. Keep the same custom theme files in each participating edition.

### Upgrade from earlier versions

1. Back up your installed edition outside Skins. Include any shared settings file and custom themes. Unload the old widgets, including both strip rows. Keep the existing folder in place for the installer.
2. **One-time tooltip migration.** If you previously set `ToolTipHidden=1` under `[Rainmeter]`, add `HideTooltips=1` just below `Theme` under `[Variables]` before installing. The installer only carries over matching variable names.
3. Run the same edition's `.rmskin` with **Backup skins** enabled (the default). Rainmeter transfers matching variables from `@Resources\Settings.inc` and `@Resources\Source.inc`, including your shared settings path. New keys keep their defaults. Custom files, comments and keys outside `[Variables]` are not migrated. Restore custom themes from your backup. If using a shared file, add new options there manually.
4. Open **Setup > Setup.ini**, load the widgets you want and select your strips again. The old numbered names are gone. Check your settings before deleting any backups.

**ZIP upgrades** do not merge settings. Back up the old folder, move it out of Skins and install the fresh ZIP. Copy your choices into the new template and restore any custom `SuiteSettings` path. Avoid overlaying folders, which leaves duplicate variants. For older mixer installs, convert `Mixer\Games.txt` to comma-separated `GameApps` and set `AutoDetectGames=0` if you used `ListedOnly.txt`.

## Work setup

Use a landscape 3840 x 2160 display at 150% Windows scaling with no taskbar on that display. The four panels use 2560 x 240 logical pixels across the bottom. Keep Rainmeter at 100% skin zoom and allow per-skin zoom. Work uses built-in Rainmeter measures and Lua. It needs no Afterburner, PowerShell worker or third-party plugin.

1. Load **SideStageOrchidWork > Setup > Setup.ini**. Drag setup fully onto the intended display. Wait for the display number to update.
2. Click **Load panels** once, then **Align here**. Close setup. To reposition later, reopen setup and use **Align here** without reloading the panels.
3. In FancyZones, create three side-by-side Canvas zones above the dashboard. Use the coordinate set matching the editor's canvas size. Shift-drag the apps into place.

| Zone | Logical X, Y | Logical W x H | Physical X, Y | Physical W x H |
|---|---|---|---|---|
| OpenCode | 0, 0 | 720 x 1200 | 0, 0 | 1080 x 1800 |
| Firefox | 720, 0 | 1120 x 1200 | 1080, 0 | 1680 x 1800 |
| Teams | 1840, 0 | 720 x 1200 | 2760, 0 | 1080 x 1800 |
| Dashboard (leave clear) | 0, 1200 | 2560 x 240 | 0, 1800 | 3840 x 360 |

For manual placement, the panels start at logical Y 1200 with X positions 0 (Clock), 520 (Time), 1280 (Desk) and 2040 (System). These are relative to the target display. Each panel can also be loaded independently.

### Work controls

- **Clock** shows local time and date. Weather starts disabled. Use **Edit settings** to set a city, latitude and longitude, then change `WeatherOff=1` to `WeatherOff=0` and refresh. This sends the configured coordinates to Open-Meteo every 15 minutes for Fahrenheit conditions and daily highs and lows.
- **Time** shows UTC, Unix seconds and four US clocks using modern US daylight saving rules. Click the Unix value to copy. **Convert timestamp** opens a local page in your default browser. It accepts Unix seconds, 13-digit milliseconds, ISO timestamps with seconds and US dates with time. Unzoned values use UTC. The page shows UTC, local, epoch seconds and milliseconds.
- **Desk** switches between a Monday-first week, quick links, a scratchpad launcher and six KQL expressions. Click a range to copy it. Use the Work shortcut settings to edit both destinations and labels.
- **Scratchpad** opens a local browser page for non-sensitive reminders. Keep its tab open. The page has no save or sync feature, but browser session recovery may retain contents. Keep case data in approved systems. Neither local page reads your clipboard or sends input to a service.
- **System** shows CPU, memory, disk space used, network throughput, uptime and the busiest reported GPU engine. An unavailable GPU counter may show zero. Change `DriveLetter` in settings to monitor another volume.

Back up local settings outside the repository before upgrading. To remove Work, unload its panels and delete the installed `SideStageOrchidWork` folder.

## Entertainment setup

The mixer and hardware panels launch local Windows PowerShell helpers. The mixer compiles the included C# source locally. Review the files for your version before loading.

| Version | Mixer | Audio source | Sensors |
|---|---|---|---|
| 1080p | [Mixer.ps1](SideStageOrchid/Mixer/Mixer.ps1) | [OrchidCore.cs](SideStageOrchid/Mixer/OrchidCore.cs) | [Sensors.ps1](SideStageOrchid/Hardware/Sensors.ps1) |
| 4K | [Mixer.ps1](SideStageOrchid4k/Mixer/Mixer.ps1) | [OrchidCore.cs](SideStageOrchid4k/Mixer/OrchidCore.cs) | [Sensors.ps1](SideStageOrchid4k/Hardware/Sensors.ps1) |

### Troubleshoot the hardware reader and mixer

**1080p and 4K home editions only.** Skip this section if both widgets work. The Work edition uses neither helper.

If **READER OFFLINE** or **NO FILE / RUN 1** persists for more than 10 seconds after loading, check whether Windows marked the extracted scripts as internet downloads. Under [RemoteSigned](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_execution_policies/), that mark can block unsigned scripts. The messages alone do not prove a block.

**1. Check the installed files.** Open Windows PowerShell 5.1 as your usual user. For 4K, change the folder name to `SideStageOrchid4k`. If you use a custom Skins directory, set `$root` to the full path of your installed edition.

```powershell
$root = Join-Path ([Environment]::GetFolderPath('MyDocuments')) 'Rainmeter\Skins\SideStageOrchid'
Get-ExecutionPolicy
Get-ExecutionPolicy -List
foreach ($file in 'Hardware\Sensors.ps1', 'Mixer\Mixer.ps1') {
    Get-Item -LiteralPath (Join-Path $root $file) -Stream * |
        Select-Object FileName, Stream
}
```

If a file is missing, check the installation path and folder nesting first. If neither script has a `Zone.Identifier` stream, skip unblocking. If the effective policy is not `RemoteSigned`, check the policy with your administrator. Keep the existing execution policy in place.

**2. Verify before unblocking.** Review the three source files linked above. If you trust them and found a download marker under `RemoteSigned`, run this in the same window. It checks all three SHA-256 hashes before removing the download mark from either script. The hashes apply to both current home ZIPs. If verification fails, stop and check the downloaded version and source.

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

### 1080p setup

At 100% Windows scaling, load **SideStageOrchid → Setup → Setup.ini** and click **Load all widgets with Network** once. If the target display begins at desktop coordinates (1920, 0), click **Align right display**. Otherwise drag the panels into place using the table below. Close setup.

### 4K setup

1. Load **SideStageOrchid4k → Setup → Setup.ini**. Drag the setup panel fully onto the intended 4K monitor. Wait for its display number to update.
2. Click **Load all widgets with Network** once. To use a subset, load only those skins in Manage instead. For local time, UTC and Unix time, choose **Strips → LogClocks.ini**.
3. Click **Align loaded widgets on this display**, then **Close setup**. Alignment uses the monitor containing setup, so it can be left, right, above or below the primary display. Run alignment again after changing the display arrangement or scaling.

The 4K skins use double the original dimensions. Alignment uses Rainmeter 5 [display variables](https://docs.rainmeter.net/manual/variables/built-in-variables/) and [per-skin zoom](https://docs.rainmeter.net/manual/bangs/#SetZoomFactor) to compensate for Windows scaling. Allow individual skin zoom. At fractional scaling, rounding can leave small seams. Use 100% scaling and 100% skin zoom as the reference layout. If alignment is unavailable, position the panels manually using the table.

## Use two strips

Both home editions use **Strips** for the main row. **Strips > Extra** is a second, optional row. Setup loads and aligns only the main row, so your existing window layout still works with one strip.

1. In Rainmeter Manage, expand your edition and open **Strips**. Choose a main widget, such as Football.ini for 1080p.
2. Expand **Strips > Extra**, pick a second widget such as QuickLinks.ini and click **Load**. Both editions use the same filenames.
3. Drag the extra strip above the main strip or into any free space. To remove it, unload the Extra variant. Each row remembers its own position when **Save position** is enabled.

Each row has ten choices. The arrows cycle through Network, Focus, Stopwatch, Week, Quick Links, Log Clocks, Storage, Trends and Stereo within that row. Select Football from Manage for either row. To leave Football, load a different variant in the same folder. Both rows share settings and themes.

To stack two strips without covering a window, change only the left FancyZones window and add the extra strip at the coordinates below. Values are physical pixels relative to the dashboard display.

| Display | Left window size | Extra X, Y | Extra size |
|---|---|---|---|
| 1080p | 1120 x 710 | 0, 710 | 1120 x 50 |
| 4K | 2240 x 1420 | 0, 1420 | 2240 x 100 |

### Upgrade from the old Football folder

Follow the [upgrade steps](#upgrade-from-earlier-versions) and choose **Strips > Football.ini**. The old Football folder is no longer needed.

## Window layout

Both layouts use the full display with no taskbar on it. All values are physical pixels from the top left of that monitor. Create **only the first two rows** as zones in the FancyZones Canvas editor. If the editor uses scaled coordinates, divide physical values by the Windows scaling factor.

| Window or widget | 1080p X, Y | 1080p W × H | 4K X, Y | 4K W × H |
|---|---|---|---|---|
| Firefox (YouTube) / Spotify | 0, 0 | 1120 × 760 | 0, 0 | 2240 × 1520 |
| Discord / ChatGPT | 1120, 0 | 800 × 900 | 2240, 0 | 1600 × 1800 |
| Switchable strip | 0, 760 | 1120 × 50 | 0, 1520 | 2240 × 100 |
| Hardware | 0, 810 | 1120 × 50 | 0, 1620 | 2240 × 100 |
| Music | 0, 860 | 624 × 220 | 0, 1720 | 1248 × 440 |
| Mixer | 624, 860 | 496 × 220 | 1248, 1720 | 992 × 440 |
| Clock and weather | 1120, 900 | 800 × 180 | 2240, 1800 | 1600 × 360 |

### Restore and switch windows with FancyZones

1. Open **PowerToys → FancyZones**. Apply the two-zone Canvas layout above to your second display.
2. Under **Window behavior**, enable **Move newly created windows to the last known zone** and turn off **Move newly created windows to the current active monitor** for this setup.
3. Hold **Shift** and drag each window by its title bar until its zone highlights. Drop Firefox and Spotify into the left zone, then Discord and ChatGPT into the right zone.
4. Focus a window and press **Win + Page Up** or **Win + Page Down** to cycle through windows snapped to that zone. Fully quit and reopen the apps to test automatic placement.

For on-demand use, start PowerToys at sign-in and open the four apps as needed. If switching fails even though the windows look aligned, Shift-drag both windows into the same zone again. [PowerToys Workspaces](https://learn.microsoft.com/en-us/windows/powertoys/workspaces) can restore window positions without snapping them, and [FancyZones switching](https://learn.microsoft.com/en-us/windows/powertoys/fancyzones) requires snapped windows.

### Fix Discord opening past the right edge

The example below is for 1080p only. If Discord already fits, skip this step. On the tested setup, Discord saved a width of 940 pixels for the 800-pixel zone. The following workaround restored the window controls and keyboard switching.

1. Quit Discord from the system tray. Press **Win + R**, enter `%AppData%\discord`, and back up `settings.json`.
2. Edit the existing file. Merge the keys below into the top-level object, updating existing keys in place. Keep unrelated settings and check the commas between entries.

```json
{
  "MIN_WIDTH": 800,
  "MIN_HEIGHT": 500,
  "IS_MAXIMIZED": false,
  "IS_MINIMIZED": false,
  "WINDOW_BOUNDS": {
    "x": 3040,
    "y": 0,
    "width": 800,
    "height": 900
  }
}
```

Discord uses desktop coordinates. This example assumes the second display starts at (1920, 0), so the right zone starts at **1920 + 1120 = 3040**. For another arrangement, add the zone’s local X and Y to the second display’s desktop origin.

Save and reopen Discord using its normal shortcut. Check that the close button is visible and test switching with ChatGPT. Repeat after quitting and reopening Discord.

These settings are unofficial and may be rewritten or ignored after an update. To undo the edit, quit Discord and restore your backup.

## Make it yours

Open [settings and themes](#settings-and-themes) to customize either home edition.

- **Strips** - [Display one or two strips](#use-two-strips) with separate controls. Select football in setup or through Manage.
- **Quick links** - [Set any button](#quick-links) to a website, folder, application or registered URI.
- **Football** - [Choose your teams](#choose-your-football-teams) before using the ticker. Both lists start empty.
- **Music** — Spotify and YouTube can both supply the current Windows media session. The 48-band visualizer follows system output. If artwork is missing, check that the app exposes playback controls to Windows.
- **Mixer** — Click a channel label to mute, scroll to adjust, or drag its slider. Discord may show IDLE until it has an audio session. Focus a fullscreen or borderless game while it plays audio for automatic detection. Use `GameApps` in settings for manual matching.
- **Hardware** — Start MSI Afterburner with CPU and GPU usage and temperature monitoring enabled. The reader can also use HWiNFO gadget data. Windows fallback readings can differ from Afterburner and unavailable temperatures show dashes.

### Choose your football teams

The 1080p and 4K tickers ship with no favorites. Add at least one team to see games.

1. Right-click a widget and select **Edit Orchid Suite settings**.
2. Find your team in ESPN's [NFL directory](https://www.espn.com/nfl/teams) or [college football directory](https://www.espn.com/college-football/teams). Open the team page and look for the short code after `/name/` in its address. For example, `/name/dal/` gives `DAL`. You can also check the abbreviation on the [NFL scoreboard](https://www.espn.com/nfl/scoreboard) or [college scoreboard](https://www.espn.com/college-football/scoreboard).
3. Under `[Variables]`, enter the codes after `NFLTeams=` or `CollegeTeams=`. Separate codes with spaces. Leave either line empty to skip that league.

Example with two NFL teams and no college teams

```ini
NFLTeams=DAL MIA
CollegeTeams=
```

4. Save the file, choose **Refresh all** and load the Football strip. Only games on the current ESPN scoreboards appear. Keep a copy of your two settings before replacing the skin during an upgrade.

## Firefox theme

[Open the Orchid theme in Firefox Color](https://color.firefox.com/?theme=XQAAgAAqBAAAAAAAAABBqYhm849SCicxcUd2CT48j3MSvfnUYEJFt2bcq0Iuu-NEtgkT5iCmJjfUpbttBKi0351IeXTT-LI2ZkMjsvS4jKB09LBTFGLocoHNU6sJ-ANhREcTHSfrzFO6-LotEnyGyUBvBVi6q0m_Q0qAm-1s-bDZmDiPp64oZQPg61c9RMh6MTdqi2oYbCJh9Kk77Fhd2bM6yxQVNarMQpgqIoufA29FcHTgIxmBWXMzLNElxpBini1j1FHxdK1IencrIOo7iR7GOdVhotGAIsN6H8QlnvY4GCYp85C14KvvjoHuO6FT4_t4SKvBgCMj9rvvAm0QjO-Lou6Dkc7cwe2iquKQm4WdFbZkxu0U7nEVyBmCOcpHzwHgxkqII54Oa2R9N8yWKBjtHLBfB4IxQlVBO_vfmZcNljwxpluxM-ndDrAB3ntohqg-gfIfzwoH8tcFKtEazEdKEagRweMWnU7ZjwGWFMObohCw_K7Qd2nm3zWM78lVjgyy_zsmcat2dfxgWgbzB9qaugCNy7hQiYDCvT-fV_pR6SymmKJWsTRzGbPG_fz0lls0DNPrrK_jzfngw-ri-3_9h3XA) or open [Preview.html](Firefox/Preview.html) locally to inspect the palette. The theme is optional and does not include wallpaper, bookmarks or a browser profile.

For a temporary test, open `about:debugging#/runtime/this-firefox`, choose **Load Temporary Add-on**, and select [manifest.json](Firefox/manifest.json). The unsigned theme is removed when Firefox restarts.

## Remove

Unload the skins in Rainmeter, then remove the installed `SideStageOrchid` or `SideStageOrchid4k` folder. The Firefox theme and FancyZones layout are managed separately.

## Add screenshots

1. Use public defaults and a clean desktop. Close personal apps, hide notifications, clear notes and avoid visible locations, teams, private links, accounts or workplace data. Use sample content for Work.
2. Choose a theme, refresh and close Setup. Press **Win + Shift + S**, select just the dashboard and save a PNG. Use the same crop for each theme. Review the image at full size.
3. On GitHub choose **Add file > Upload files**. Drag in a folder named `screenshots` containing `home-orchid.png`, `home-dark.png`, `home-glacier.png`, `home-ember.png`, `home-4k.png` or `work-4k.png`. Review the upload and commit.
4. Edit this README and insert a line for each uploaded image below the introduction. For example, use `![Home dashboard in the Dark theme](screenshots/home-dark.png)`. Match capitalization exactly. Preview before committing.

## Rebuild downloads

From a clean Git checkout, review and commit the public skin sources first. Run `python tools/package.py` with Python 3.9+ and Git. The builder reads the three edition folders from `HEAD`, excluding uncommitted changes. Review all six files in `downloads` before publishing.

## License

Orchid Suite is distributed under the [MIT License](LICENSE). A copy is included in each skin ZIP.

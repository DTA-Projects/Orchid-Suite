# Orchid Suite

Orchid Suite is a Windows 11 Rainmeter suite built around a distinctive desktop aesthetic, inspired by Opeth's *Orchid* and the author's personal wallpaper. It combines media controls and useful system information with an emphasis on a cohesive, uncluttered desktop.

You do not need the author's wallpaper or any prior Rainmeter experience to use the suite. The default design has its own identity, and you can personalize your desktop without needing to reproduce the author's setup.

## Choose a version

| Version | Recommended for | Get started |
| --- | --- | --- |
| **2.2 — Stable** | A complete dashboard with Home, Work and compact layouts | [Installation and setup](#download-and-install) |
| **3.0 Alpha 13 — Preview** | Trying the simpler Home design and its four widgets; willing to test and report issues | [Preview guide](preview/) |

> [!NOTE]
> The 3.0 preview is a work in progress, not a replacement for the stable release yet. It installs separately as `OrchidLab` and does not include the Work layout. New Rainmeter users who want the complete current feature set should start with 2.2.

[Changelog](CHANGELOG.md) · [Preview source](preview/OrchidLab/) · [License](#license)

## Stable 2.2 guide

[**Install OrchidSuite.rmskin**](https://github.com/DTA-Projects/Orchid-Suite/raw/refs/heads/main/downloads/OrchidSuite.rmskin) | [Manual ZIP](https://github.com/DTA-Projects/Orchid-Suite/raw/refs/heads/main/downloads/OrchidSuite.zip) | [Upgrade from SideStage](#upgrade-from-earlier-versions)

![Stable 2.2 Home in Orchid with network and hardware stats, music controls, volume mixer and clock](screenshots/home-orchid.png)

[Compare layouts and themes](#layouts-and-themes) · [Custom configurations](#custom-configurations) · [Settings guide](#settings-and-themes)

## Download and install

1. Install [Rainmeter 5.0 or later](https://www.rainmeter.net/changes-5.0/). Leave **Force** off in the default zoom settings so the widgets can resize independently. [PowerToys](https://github.com/microsoft/PowerToys) is optional.
2. Open `OrchidSuite.rmskin`, leave **Load included skins** checked and click **Install**. On a new installation, you should see the welcome guide. The widgets appear after you apply a layout.
3. Move the entire Setup window onto the monitor you want to use. Check the resolution and DPI. Leave taskbar and resolution on **Auto** for the first pass.
4. Pick a layout and click its review button. For example, **Review Home layout** lets you turn widgets on or off before loading them. Check the [Home helper requirements](#entertainment-setup) before enabling Mixer or Hardware.
5. Click **Apply layout**. Wait for the widgets to resize and move into place before closing Setup.

If Setup doesn't open, load **OrchidSuite → Setup → Setup.ini** in Manage Rainmeter. For the manual ZIP, copy the single `OrchidSuite` folder into `Documents\Rainmeter\Skins` first, then choose **Refresh all**. Check for an extra nested `OrchidSuite` folder if it doesn't appear.

After changing monitors, scaling or the taskbar, right-click a widget, choose **Orchid Suite setup** and reapply the layout.

After you apply a layout, Setup opens directly to the layout controls. Click the **Orchid Suite** title in Setup to revisit the guide. Closing the guide before applying leaves the first-run step unfinished.

| Choose a display and layout | Review widgets before applying |
| --- | --- |
| ![Welcome guide with four layout choices](screenshots/welcome.png) | ![Home setup with automatic sizing and optional widgets](screenshots/setup.png) |

### Layouts and themes

| Layout | Best fit | Default widgets |
|---|---|---|
| Home | Media and chat, including 1080p and 4K | Music, Mixer, Hardware, Clock/Weather and one strip. A second strip is optional. |
| Compact Home | Laptop media controls | Quick Links from Home links, Hardware, Music and Mixer |
| Compact Work | Laptop reference tools | Clock/Weather and Desk with the Work links, calendar and scratchpad |
| Work | Wide dashboard below three windows | Clock, Time, Desk and System |

**Compact Home** centers shortcuts, hardware and audio controls below your windows.

![Compact Home with Quick Links above the hardware strip, player and mixer](screenshots/compact-home.png)

**Compact Work** pairs the local clock with a tabbed planner.

![Compact Work with a clock and the current week](screenshots/compact-work.png)

**Work** adds UTC, time zones and system stats in a single row.

![Work with local time, UTC, four US time zones, a weekly calendar and system usage](screenshots/work.png)

<details>
<summary>Compare Home in Dark, Glacier and Ember</summary>

The first screenshot in the [stable 2.2 guide](#stable-22-guide) shows the same layout in Orchid. Switch themes in **Settings dashboard > General**.

**Dark**

![Home with black panels and gray controls](screenshots/home-dark.png)

**Glacier**

![Home with navy panels and cyan controls](screenshots/home-glacier.png)

**Ember**

![Home with dark brown panels and orange controls](screenshots/home-ember.png)

</details>

Each Apply replaces the active OrchidSuite dashboard on one monitor. It unloads unselected OrchidSuite panels. Other suites stay open. Each layout remembers its own widget switches. Taskbar mode, resolution and widget size are shared. Compact Home, Compact Work and Work show a schematic preview with disabled widgets dimmed. Compact layouts center a single remaining bottom panel. Home and Work can leave empty slots. The universal package includes the Home helpers even for Work, but only loading Hardware or Mixer starts them.

### Taskbar and sizing

| Setup choice | Placement |
|---|---|
| **Auto** (default) | Use the Windows work area of the selected monitor. Handles a taskbar on every display, just the primary, or no reserved space. Auto-hide follows the area Windows reports. |
| **Reserve space** | Respect the work area and leave at least 48 logical pixels at the bottom. Useful for a taskbar that slides into view. A visible bottom taskbar already using that space counts toward the 48. |
| **Full display** | Use the whole monitor. A visible taskbar can cover the widgets. |

These choices only position widgets. To change Windows itself, open **Settings > Personalization > Taskbar > Taskbar behaviors**. Setup saves `TaskbarMode=Auto`, `Reserve` or `Full` in `@Resources\Settings.inc`.

Leave **Resolution** on Auto for the detected monitor. Click or scroll to cap the layout at a smaller physical resolution. **Widget size** adjusts from 50% to 100% of the fitted size. Compact Home and Compact Work cap automatic zoom at 100% before applying this setting. They shrink on smaller screens and stay centered at the bottom. Windows DPI scaling still applies. Full Home and Work continue to scale up.

On a 1920 x 1080 display at 100% DPI with no taskbar, the default Compact Home dashboard is 1120 x 320 at (400, 760). Compact Work is 1280 x 240 at (320, 840). If you reduced Widget size to compensate for oversized panels in 2.1, set it back to 100% and click **Apply layout**.

Neither control changes Windows resolution. Rainmeter uses [logical display coordinates](https://docs.rainmeter.net/manual/variables/built-in-variables/) and [skin zoom](https://docs.rainmeter.net/manual/arranging-skins/) in whole percentages. At fractional sizes a small centered margin or pixel seam is possible. If Setup or Settings is too tall, reduce that skin's zoom from its context menu.

The window tables below are full-screen examples. For a bottom taskbar, subtract the reserved height from window heights and widget Y positions in the same units. For example, a 48 px taskbar on 1080p at 100% moves the Home strip from Y 760 to 712. The two app zones become 1120 x 712 and 800 x 852. Setup reports the highest widget's Y in logical pixels. FancyZones remains manual.

## Settings and themes

### Settings dashboard

Click **Settings dashboard** in Setup, right-click a widget and select **Orchid Suite dashboard**, or load **Settings > Settings.ini** in Rainmeter 5. This uses built-in TextEdit fields and Lua. Work needs no PowerShell for the dashboard.

![General settings with four themes, tooltip and weather switches, sample coordinates and drive selection](screenshots/settings.png)

| Tab | Controls |
|---|---|
| General | Theme, tooltips, weather, city, coordinates and drive |
| Home controls | Football teams, three mixer apps, games, automatic detection and focus minutes |
| Home links | Six labels and destinations for the Quick Links strip and Studio Desk |
| Work links | Six labels and destinations for Work and Compact Work Desk |

Click a theme or switch, or edit a field and press **Enter**. Moving focus away also stages edits. Review the pending count, then click **Apply + refresh all**. This writes changed keys to the active settings file and refreshes all Rainmeter skins, which can reset running timers. **Discard** reloads the last saved settings. Closing with **X** drops pending edits. Choose **Layout setup** in the dashboard for layout, taskbar and sizing controls. Apply any pending edits before switching panels.

Use **Open config** or right-click a widget and choose **Edit Orchid Suite settings** for direct editing in Notepad. Avoid editing in two places at once. Use the file for special characters such as URL fragments containing a number sign. Save manual changes and choose **Refresh all** in Rainmeter. The default path is `@Resources\Settings.inc` inside OrchidSuite.

| Theme setting | Rainmeter colors |
|---|---|
| `Theme=Orchid` | Deep plum, pink and peach (default) |
| `Theme=Dark` | Near-black panels, charcoal controls, gray highlights and off-white text |
| `Theme=Glacier` | Midnight blue, cyan and ice blue |
| `Theme=Ember` | Dark brown, copper and amber |

To use the grayscale palette, set `Theme=Dark`, save and choose **Refresh all**. The Firefox theme and the two local browser tools keep their own colors. To build a custom palette, copy an existing file under `@Resources\Themes`, rename it, edit the RGB values and set `Theme` to its name without `.inc`.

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

Use trusted shortcut destinations only. Keep personal settings outside the public repository. Only the widgets you load use their corresponding options.

### Show or hide tooltips

Tooltips are on by default. In the active settings file under `[Variables]`, set `HideTooltips=1` to hide them or `HideTooltips=0` to show them. Leave `ToolTipHidden=#HideTooltips#` under `[Rainmeter]` unchanged. Save and choose **Refresh all**. Both strips and all other widgets using this file follow the same preference.

### Quick links

All six buttons in each set work the same way. Right-click a widget, choose **Edit Orchid Suite settings**, and change the label and destination with the same number. Use `HomeLabel1` and `HomeLink1` through 6 for home, or `Label1` and `Link1` through 6 for Work. Save and **Refresh all**. The existing ChatGPT shortcut works in any slot.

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

When updating just the shortcut buttons, copy both `@Resources\QuickLinks.lua` and `Strips\QuickLinks.ini` or `Work\Desk\Desk.ini`. Keep your existing `Settings.inc` and refresh.

### Upgrade from earlier versions

**From SideStageOrchid, SideStageOrchid4k or SideStageOrchidWork**

Rainmeter looks for a different root folder in this release, so it can't transfer your settings automatically.

1. Back up your old folder outside Skins and unload the old widgets.
2. Install the new package. Open **Settings dashboard → Open config**.
3. Copy matching personal values from the old `@Resources\Settings.inc` into the new template. Keep the new layout keys and theme include.
4. If you used `ToolTipHidden=1` under `[Rainmeter]`, set `HideTooltips=1` under `[Variables]`.
5. Save, refresh and apply the layout.

Keep the [previous installers](https://github.com/DTA-Projects/Orchid-Suite/tree/cbbd0452328e86cd52a019011f4518cba74b0f93/downloads) for rollback if needed.

**Updating from 2.0.** Back up your settings, then run the new installer with **Backup skins** enabled. The old Compact choice opens as Compact Work and initially inherits your existing Clock and Desk choices. Click **Apply layout** to save these independently. Compact Home always uses the Home shortcuts, leaving both full Home strip choices intact. Review the [Home helpers](#entertainment-setup) before applying Compact Home, or disable Hardware and Mixer to skip them.

**Future OrchidSuite upgrades.** Back up local files and leave the installed folder in place. Use the installer with **Backup skins** enabled to transfer matching variables in `@Resources\Settings.inc` and `@Resources\Source.inc`. New options retain their defaults. Restore custom theme files separately. Manual ZIP installs require merging your settings by hand. Keep private settings out of Git.

## Work setup

Select **Work** and apply on the intended display. The example uses a 3840 x 2160 display at 150% Windows scaling without a taskbar. Work needs no Afterburner, PowerShell worker or third-party plugin. Create three side-by-side Canvas zones in FancyZones using the units shown by your editor. Shift-drag the apps into place.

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

## Entertainment setup

Mixer and Hardware launch local Windows PowerShell helpers. Mixer compiles the C# source locally. Review [Mixer.ps1](OrchidSuite/Mixer/Mixer.ps1), [OrchidCore.cs](OrchidSuite/Mixer/OrchidCore.cs) and [Sensors.ps1](OrchidSuite/Hardware/Sensors.ps1) before loading.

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

## Use two strips

Select Home, enable **Main strip** and **Extra strip**, then click or scroll the Main and Extra selectors to choose their variants. Click **Apply layout**. For example, choose Football and QuickLinks. You can also load variants manually from **Strips** and **Strips > Extra**. Applying Setup restores your saved choices.

Each row has ten choices. The arrows cycle through Network, Focus, Stopwatch, Week, Quick Links, Log Clocks, Storage, Trends and Stereo within that row. Select Football from Manage for either row. To leave Football, load a different variant in the same folder. Both rows share settings and themes.

To stack two strips without covering a window, change only the left FancyZones window and add the extra strip at the coordinates below. Values are physical pixels relative to the dashboard display.

| Display | Left window size | Extra X, Y | Extra size |
|---|---|---|---|
| 1080p | 1120 x 710 | 0, 710 | 1120 x 50 |
| 4K | 2240 x 1420 | 0, 1420 | 2240 x 100 |

## Window layout

These are Home reference coordinates for full displays at 100% Windows scaling. Use physical pixels from the top left of the monitor. Create **only the first two rows** in the FancyZones Canvas editor. Divide by the Windows scaling factor if your editor shows logical units. See [Taskbar and sizing](#taskbar-and-sizing) for adjustments.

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

## Custom configurations

The [custom folder](custom/) contains optional layouts built from existing widgets. The standard downloads and screenshots still show the original layouts. These examples assume a 1920 × 1080 display with no taskbar on that monitor.

| Available configuration | Widget placement | App space above it |
| --- | --- | --- |
| [Aligned Home](custom/Home-1080p/) | A 220 px clock lines up with the player and mixer. Quick Links and Hardware stay on the left. | 1120 × 760 and 800 × 860 |
| [Studio](custom/Studio-1080p/) | Player with visualizer, mixer, System with CPU and GPU temperatures, Desk with Home links and Work clock share one 180 px row. | 1120 × 900 and 800 × 900 |

Every player supports the same timeline controls when the media session allows seeking. Each guide includes installation, switching and FancyZones dimensions.

### Ideas for future layouts

- **Mirrored Home** moves the clock and narrow app zone to the left, with the player, mixer and strips under the right-hand browser.
- **Desk and media** puts a wider Work Desk between the player and mixer. Move the clock above Desk and keep the app zones on either side taller.
- **Right sidebar** stacks the Work clock, System, mixer and player along the right edge for a full-height app on the left.
- **Wide Studio** keeps the five-panel order on an ultrawide screen and gives the extra width to track titles and Desk shortcuts.

## Make it yours

Open [settings and themes](#settings-and-themes) to customize Home.

- **Strips** - [Display one or two strips](#use-two-strips) with separate controls. Select football in setup or through Manage.
- **Quick links** - [Set any button](#quick-links) to a website, folder, application or registered URI.
- **Football** - [Choose your teams](#choose-your-football-teams) before using the ticker. Both lists start empty.
- **Music** — Spotify and YouTube can both supply the current Windows media session. In Home, Compact Home, Aligned Home and Studio, click the timeline to jump to a position. Scroll down over it to rewind or up to advance by 5% of the track or video per step. The active Windows media session must support seeking. The 48-band visualizer follows system output. If artwork is missing, check that the app exposes playback controls to Windows.
- **Mixer** — Click a channel label to mute, scroll to adjust, or drag its slider. Discord may show IDLE until it has an audio session. Focus a fullscreen or borderless game while it plays audio for automatic detection. Use `GameApps` in settings for manual matching.
- **Hardware** — Start MSI Afterburner with CPU and GPU usage and temperature monitoring enabled. The reader can also use HWiNFO gadget data. Windows fallback readings can differ from Afterburner and unavailable temperatures show dashes.

### Choose your football teams

The ticker ships with no favorites. Add at least one team to see games.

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

Back up settings, unload OrchidSuite skins in Rainmeter and remove the installed `OrchidSuite` folder. The Firefox theme and FancyZones layout are managed separately.

## Documentation approach

Orchid's guides follow the spirit of [ModdingLinked](https://vivanewvegas.moddinglinked.com/intro.html): explain the intended experience and requirements first, then guide the reader through a working setup before introducing optional customization.

- Write for someone who has never installed a Rainmeter suite, without assuming they know its menu names or folder structure.
- Keep required steps in order; label optional features clearly and state what they change.
- Disclose external services, local scripts, permissions, known limitations and recovery steps where relevant.
- Use screenshots to demonstrate real steps and results, not to replace instructions. Keep examples free of private information.
- Keep stable instructions separate from preview instructions. Do not describe planned features as available.

## Add screenshots

1. Use public defaults and a clean desktop. Close personal apps, hide notifications, clear notes and avoid visible locations, teams, private links, accounts or workplace data. Use sample content for Work.
2. Choose a theme, refresh and close Setup. Press **Win + Shift + S**, select just the dashboard and save a PNG. Use the same crop for each theme. Review the image at full size.
3. Upload the PNG to the [screenshots folder](screenshots/). To replace an existing preview, keep its filename.
4. For a new image, add a relative image link with descriptive alt text near the corresponding section. Preview the README and check the image before committing.

## Rebuild downloads

From a clean Git checkout, review and commit the public skin sources first. Run `python tools/package.py` with Python 3.9+ and Git. The builder reads the OrchidSuite folder from `HEAD`, excluding uncommitted changes. Review both files in `downloads` before publishing.

Run `python tests/test_downloads.py` to check package contents and control spacing. With a Lua interpreter, run `lua tests/layout.lua` to check the welcome flow, profile migration, widget selection and placement.

## License

Original software, including scripts, configuration files and code examples, is licensed under [GNU GPLv3](LICENSE) (`GPL-3.0-only`).

Original documentation, including this README, guides and diagrams, is licensed under [CC BY-SA 4.0](LICENSE-DOCS). Credit [DTA-Projects](https://github.com/DTA-Projects/Orchid-Suite), link to the license, indicate changes and share adaptations under the same or a compatible license.

The existing 2.2 downloads and custom installers retain their original terms. The source licenses above apply from this revision forward.

Third-party materials retain their own terms. Earlier versions distributed under the [MIT license](https://github.com/DTA-Projects/Orchid-Suite/blob/540c3b0c5245b50feec86d4cae562047db9340b7/LICENSE) retain those terms.

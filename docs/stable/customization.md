# Orchid Suite 2.2 — customization

[Introduction](../../README.md) · [Previous: Layouts and placement](layouts.md) · [Troubleshooting](troubleshooting.md)

Start with a working installation, then change one setting or optional feature at a time. Keep a private copy of settings before adjusting them. The default Orchid identity is part of the suite; you are not required to match the author's wallpaper or personal desktop.

## Settings and themes

### Settings dashboard

Click **Settings dashboard** in Setup, right-click a widget and select **Orchid Suite dashboard**, or load **Settings > Settings.ini** in Rainmeter 5. This uses built-in TextEdit fields and Lua. Work needs no PowerShell for the dashboard.

![General settings with four themes, tooltip and weather switches, sample coordinates and drive selection](../../screenshots/settings.png)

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

## Make it yours

Open [settings and themes](#settings-and-themes) to customize Home.

- **Strips** - [Display one or two strips](layouts.md#use-two-strips) with separate controls. Select football in setup or through Manage.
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

## Custom configurations

The [custom folder](../../custom/) contains optional layouts built from existing widgets. The standard downloads and screenshots still show the original layouts. These examples assume a 1920 × 1080 display with no taskbar on that monitor.

| Available configuration | Widget placement | App space above it |
| --- | --- | --- |
| [Aligned Home](../../custom/Home-1080p/) | A 220 px clock lines up with the player and mixer. Quick Links and Hardware stay on the left. | 1120 × 760 and 800 × 860 |
| [Studio](../../custom/Studio-1080p/) | Player with visualizer, mixer, System with CPU and GPU temperatures, Desk with Home links and Work clock share one 180 px row. | 1120 × 900 and 800 × 900 |

Every player supports the same timeline controls when the media session allows seeking. Each guide includes installation, switching and FancyZones dimensions.

### Ideas for future layouts

- **Mirrored Home** moves the clock and narrow app zone to the left, with the player, mixer and strips under the right-hand browser.
- **Desk and media** puts a wider Work Desk between the player and mixer. Move the clock above Desk and keep the app zones on either side taller.
- **Right sidebar** stacks the Work clock, System, mixer and player along the right edge for a full-height app on the left.
- **Wide Studio** keeps the five-panel order on an ultrawide screen and gives the extra width to track titles and Desk shortcuts.

## Firefox theme

[Open the Orchid theme in Firefox Color](https://color.firefox.com/?theme=XQAAgAAqBAAAAAAAAABBqYhm849SCicxcUd2CT48j3MSvfnUYEJFt2bcq0Iuu-NEtgkT5iCmJjfUpbttBKi0351IeXTT-LI2ZkMjsvS4jKB09LBTFGLocoHNU6sJ-ANhREcTHSfrzFO6-LotEnyGyUBvBVi6q0m_Q0qAm-1s-bDZmDiPp64oZQPg61c9RMh6MTdqi2oYbCJh9Kk77Fhd2bM6yxQVNarMQpgqIoufA29FcHTgIxmBWXMzLNElxpBini1j1FHxdK1IencrIOo7iR7GOdVhotGAIsN6H8QlnvY4GCYp85C14KvvjoHuO6FT4_t4SKvBgCMj9rvvAm0QjO-Lou6Dkc7cwe2iquKQm4WdFbZkxu0U7nEVyBmCOcpHzwHgxkqII54Oa2R9N8yWKBjtHLBfB4IxQlVBO_vfmZcNljwxpluxM-ndDrAB3ntohqg-gfIfzwoH8tcFKtEazEdKEagRweMWnU7ZjwGWFMObohCw_K7Qd2nm3zWM78lVjgyy_zsmcat2dfxgWgbzB9qaugCNy7hQiYDCvT-fV_pR6SymmKJWsTRzGbPG_fz0lls0DNPrrK_jzfngw-ri-3_9h3XA) or open [Preview.html](../../Firefox/Preview.html) locally to inspect the palette. The theme is optional and does not include wallpaper, bookmarks or a browser profile.

For a temporary test, open `about:debugging#/runtime/this-firefox`, choose **Load Temporary Add-on**, and select [manifest.json](../../Firefox/manifest.json). The unsigned theme is removed when Firefox restarts.

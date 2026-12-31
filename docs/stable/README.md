# Orchid Suite 2.2 — installation and setup

[Introduction](../../README.md) · [Next: Layouts and placement](layouts.md)

This is the guide for the stable universal Rainmeter suite. If you want to test the separate 3.0 alpha, use the [preview guide](../../preview/) instead.

## Requirements

- Windows 11 and Rainmeter 5.0 or later.
- A monitor with enough usable space for the chosen layout. The reference examples cover 1080p and 4K; Setup adjusts to the selected monitor, DPI and work area.
- Optional: [PowerToys](https://github.com/microsoft/PowerToys) for window snapping, a Windows media-session application for playback, and supporting hardware monitoring software for additional sensor readings.

The Home and Compact Home layouts can run local PowerShell helpers for Mixer and Hardware. Review the [helper prerequisites](troubleshooting.md#entertainment-setup) before enabling them. Skip the helper widgets if you cannot or do not want to run those scripts. Work and Compact Work do not require them.

## Choose an installation method

The Rainmeter installer loads Setup and helps you select a layout. Use the manual ZIP only if you want to install the files yourself. Choose one method. If upgrading, read [Upgrade from earlier versions](#upgrade-from-earlier-versions) first.

## Download and install

1. Install [Rainmeter 5.0 or later](https://www.rainmeter.net/changes-5.0/). Leave **Force** off in the default zoom settings so the widgets can resize independently.
2. Download [OrchidSuite.rmskin for v2.2.0](https://github.com/DTA-Projects/Orchid-Suite/releases/download/v2.2.0/OrchidSuite.rmskin) and open it, leave **Load included skins** checked and click **Install**. On a new installation, you should see the welcome guide. The widgets appear after you apply a layout.
3. Move the entire Setup window onto the monitor you want to use. Check the resolution and DPI. Leave taskbar and resolution on **Auto** for the first pass.
4. Pick a layout and click its review button. For example, **Review Home layout** lets you turn widgets on or off before loading them. Check the [Home helper requirements](troubleshooting.md#entertainment-setup) before enabling Mixer or Hardware.
5. Click **Apply layout**. Wait for the widgets to resize and move into place before closing Setup.

If Setup doesn't open, load **OrchidSuite → Setup → Setup.ini** in Manage Rainmeter. For the [manual ZIP](https://github.com/DTA-Projects/Orchid-Suite/releases/download/v2.2.0/OrchidSuite.zip), extract the single `OrchidSuite` folder into `Documents\Rainmeter\Skins` first, then choose **Refresh all**. Check for an extra nested `OrchidSuite` folder if it doesn't appear.

After changing monitors, scaling or the taskbar, right-click a widget, choose **Orchid Suite setup** and reapply the layout.

After you apply a layout, Setup opens directly to the layout controls. Click the **Orchid Suite** title in Setup to revisit the guide. Closing the guide before applying leaves the first-run step unfinished.

| Choose a display and layout | Review widgets before applying |
| --- | --- |
| ![Welcome guide with four layout choices](../../screenshots/welcome.png) | ![Home setup with automatic sizing and optional widgets](../../screenshots/setup.png) |

## Verify your installation

- [ ] Setup detects the intended monitor, resolution and scaling.
- [ ] Applying your selected layout shows only the widgets you chose and keeps them inside the usable display.
- [ ] The clock and system information update; if you selected media controls, test with a supported player.
- [ ] If you selected optional helpers, verify their readings and check Rainmeter's log if any report an error.

You can stop here with a working dashboard. Continue with [layouts and placement](layouts.md) if you want to arrange application windows, or [customize the appearance and widgets](customization.md). See [troubleshooting](troubleshooting.md) if something is not working.

## Upgrade from earlier versions

**From SideStageOrchid, SideStageOrchid4k or SideStageOrchidWork**

Rainmeter looks for a different root folder in this release, so it can't transfer your settings automatically.

1. Back up your old folder outside Skins and unload the old widgets.
2. Install the new package. Open **Settings dashboard → Open config**.
3. Copy matching personal values from the old `@Resources\Settings.inc` into the new template. Keep the new layout keys and theme include.
4. If you used `ToolTipHidden=1` under `[Rainmeter]`, set `HideTooltips=1` under `[Variables]`.
5. Save, refresh and apply the layout.

Keep the [previous installers](https://github.com/DTA-Projects/Orchid-Suite/tree/cbbd0452328e86cd52a019011f4518cba74b0f93/downloads) for rollback if needed.

**Updating from 2.0.** Back up your settings, then run the new installer with **Backup skins** enabled. The old Compact choice opens as Compact Work and initially inherits your existing Clock and Desk choices. Click **Apply layout** to save these independently. Compact Home always uses the Home shortcuts, leaving both full Home strip choices intact. Review the [Home helpers](troubleshooting.md#entertainment-setup) before applying Compact Home, or disable Hardware and Mixer to skip them.

**Future OrchidSuite upgrades.** Back up local files and leave the installed folder in place. Use the installer with **Backup skins** enabled to transfer matching variables in `@Resources\Settings.inc` and `@Resources\Source.inc`. New options retain their defaults. Restore custom theme files separately. Manual ZIP installs require merging your settings by hand. Keep private settings out of Git.

## Remove

Back up settings, unload OrchidSuite skins in Rainmeter and remove the installed `OrchidSuite` folder. The Firefox theme and FancyZones layout are managed separately.

Back up local theme files and settings before removal. If you also installed OrchidLab, unload and remove it separately using its [preview removal instructions](../../preview/#removal).

# Orchid Suite 3.0 — Alpha 13

[Back to Orchid Suite](../)

## Introduction

This preview explores a simpler Orchid Home dashboard, with the personal *Orchid*-inspired visual identity of the suite at its center. It is designed around four independently loadable widgets rather than a collection of separate layouts.

| Widget | Purpose |
| --- | --- |
| Player | Playback controls, artwork and an audio visualizer |
| Mixer | Windows master and per-application volume controls |
| Performance | CPU, GPU, memory and network readings |
| Clock | Local time, calendar, timer and optional weather forecast |

The wallpaper shown in the author's personal setup is not required. Start with the default appearance and customize it once the widgets are working.

> [!IMPORTANT]
> This is an alpha release. It is not the final 3.0 release and does not include Work, full layout automation or dynamic album colors. It installs alongside 2.2 in a separate `OrchidLab` folder. Keep [stable 2.2](../docs/stable/README.md) installed if you rely on Work.

## Requirements

- Windows 11 and [Rainmeter 5](https://www.rainmeter.net/).
- For the included arrangement command: a 1920 × 1080 display at 100% Windows scaling and Rainmeter zoom, without a taskbar occupying the layout area. Other displays can use manual placement.
- For media controls: an application that publishes a Windows media session. Support for seeking depends on the application.
- Optional: the Mixer and additional hardware sensor reader require their local Windows PowerShell helpers. MSI Afterburner or supported HWiNFO Gadget data can supply additional readings. Neither optional helper is needed for the player, clock or default Windows performance counters.

No weather configuration is required to get started.

## Installation

Choose one installation method.

### Rainmeter installer (recommended)

1. Download [OrchidLab-3.0.0-alpha.13.rmskin](https://github.com/DTA-Projects/Orchid-Suite/raw/refs/heads/main/downloads/OrchidLab-3.0.0-alpha.13.rmskin).
2. If updating an older OrchidLab alpha, unload its widgets first. Unload any overlapping stable widgets, but do not remove the stable installation.
3. Open the installer, leave **Load included skins** checked and select **Install**.
4. The player should appear on your desktop.

### Manual installation

1. Download the [Alpha 13 ZIP](https://github.com/DTA-Projects/Orchid-Suite/raw/refs/heads/main/downloads/OrchidLab-3.0.0-alpha.13.zip).
2. Extract the single `OrchidLab` folder into your Rainmeter Skins folder (normally `Documents\Rainmeter\Skins`). Do not create an extra nested OrchidLab folder.
3. Right-click the Rainmeter notification-area icon and select **Refresh all**.
4. Open **Manage Rainmeter → OrchidLab → Player → Player.ini** and load the skin.

Use the packaged ZIP rather than the raw source folder for manual installation; the packaged configuration files have the correct encoding.

## Initial setup

1. Drag the player by its background to your desired monitor.
2. Play media in an app that publishes a Windows media session. Confirm that artwork and playback controls respond. Other desktop audio can contribute to the visualizer during playback.
3. Open **Manage Rainmeter → OrchidLab** and load the Performance and Clock skins individually if desired. They can run without the Mixer or the optional sensor reader.

### Arrange the full dashboard (optional)

> [!IMPORTANT]
> **Arrange Home 1080p** loads all four widgets, including Mixer, which runs a local PowerShell helper, compiles the included C# source and controls actual Windows volume. Review [Mixer.ps1](OrchidLab/Mixer/Mixer.ps1) and [OrchidCore.cs](OrchidLab/Mixer/OrchidCore.cs) before loading it. If scripts are restricted, leave Mixer unloaded; do not change the execution policy to run the preview.

On the reference 1080p display, drag the player flush with the bottom-left corner and right-click it → **Arrange Home 1080p**. Repeat after moving the player.

For other resolutions, display scaling or visible taskbars, load the desired skins individually and drag them into place. The automatic arrangement is not a general-purpose monitor layout tool. It does not move other applications or hide the Windows taskbar.

## Personalization and optional features

Configure only the features you want after confirming the initial setup works.

### Player

- Click the visualizer name to cycle through Aurora, Prism, Silk and Off. Scroll on the Aurora label to adjust its response.
- Use the player context menu to choose the idle animation or display your own idle artwork. You can use a local PNG or JPEG without changing your desktop wallpaper.
- Off disables visualizer animation, but its audio measures still run.

### Mixer

- Click or drag a slider to change volume, or use its speaker button to mute or restore it. Start at a comfortable listening level; adjustments persist in Windows.
- Click the output name to open Windows Sound.
- Enable audio activity from the Mixer context menu if you want peak indicators. This increases polling frequency.
- To change the three application slots, edit `MixerApp1` through `MixerApp3` in `@Resources/Settings.inc` using process names without `.exe`, then refresh Mixer.

### Performance

The default widget uses Windows counters. For CPU and GPU temperatures, enable appropriate monitoring in MSI Afterburner, then right-click Performance → **Enable Afterburner**. The included reader can also try HWiNFO Gadget data when supported Afterburner readings are not available; mixed reader and Windows fallback sources may be indicated. This starts an optional local PowerShell reader. Review the reader source before enabling it. Missing temperatures can appear as dashes; choose **Use Windows counters** to disable the reader again.

### Clock

Use the tabs to switch between the local week, monthly calendar, five-day forecast and timer.

Weather starts disabled. To enable it:

1. Right-click Clock → **Edit weather and clock settings**.
2. Enter a city label and approximate decimal latitude and longitude.
3. Set `WeatherOff=0`. Set `Celsius=1` if you prefer Celsius.
4. Save the file, then right-click Clock → **Apply Home settings**.

When enabled, weather sends your configured coordinates to [Open-Meteo](https://open-meteo.com/) every 15 minutes. Use approximate city coordinates, not a home address.

The timer supports a visual completion alert only. Refreshing or unloading Clock clears the timer.

## Troubleshooting

| Symptom | What to check |
| --- | --- |
| Widgets overlap or extend behind the taskbar | Use manual placement if your display differs from the reference layout. |
| Player appears idle while media plays | Check whether the application publishes its media state to Windows. |
| Mixer or sensor reader stops after sleep | Refresh the affected skin. If scripts are restricted, keep the associated feature disabled. |
| No temperature readings | Check sensor availability and the optional reader settings. Windows counters remain available. |
| Weather is blank | Confirm that weather was enabled intentionally, coordinates are configured and the service is reachable. |

Before reporting an issue, check **Rainmeter → About → Log** for errors. Include the preview version, monitor resolution and scaling, affected widget and steps to reproduce. Remove personal paths, coordinates and private helper state before sharing logs or settings. Do not use Alpha 9; a startup hang was observed during testing.

For additional controls, exact reference layout coordinates and technical notes shipped with the alpha, see the [included release README](OrchidLab/README.txt). The online guide is the recommended starting path; the packaged README preserves alpha-specific technical and test notes. Package/model checks are not a substitute for live Windows and Rainmeter testing.

## Removal

Unload all four OrchidLab skins and allow ten seconds for local helpers to stop. Back up any personal settings you want to retain, then remove only the installed `OrchidLab` folder. Your stable `OrchidSuite` installation remains separate. Restore any Windows volume levels you changed if necessary.

## Build from source

This section is for contributors, not required for installation.

With Python 3.10 or newer, run `python verify.py` from [`preview/OrchidLab`](OrchidLab/). It builds the installer and ZIP in the source directory, checks package contents and runs calendar, timer and weather model checks. Review the outputs before publishing; this command does not update the repository's public downloads automatically.

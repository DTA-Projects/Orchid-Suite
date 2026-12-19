# Studio • five panels in one row

[**Install OrchidSuite-Studio-1080p.rmskin**](https://github.com/DTA-Projects/Orchid-Suite/raw/refs/heads/main/custom/Studio-1080p/OrchidSuite-Studio-1080p.rmskin) | [Get the base suite](../../README.md#download-and-install)

**Requires Orchid Suite 2.2 and Rainmeter 5.** This add-on merges into the installed suite and leaves your settings in place.

Studio fits the Home player and mixer beside the Work system monitor, tabbed Desk and local clock. All five panels share the selected theme. The music panel keeps its cover art, transport buttons, click-to-seek timeline and 48-band output visualizer. The mixer keeps its five independent sliders.

## Install and switch

1. Install [Orchid Suite 2.2](../../README.md#download-and-install) and follow the [Home helper instructions](../../README.md#entertainment-setup) for Mixer and Hardware. Studio starts the existing Sensors.ps1 reader without loading the Hardware strip. CPU and GPU temperatures appear in °C alongside utilization. Enable monitoring in MSI Afterburner or HWiNFO Gadget. Missing readings and samples older than five seconds show `--`.
2. Double-click the downloaded `.rmskin` and choose **Install**. This adds five Studio variants, a temperature script and a launcher. For manual installation, merge the adjacent `OrchidSuite` folder into your Rainmeter Skins directory instead.
3. In Rainmeter, choose **Refresh all** and load **OrchidSuite → Setup → Studio.ini**. Move the launcher to the target display and click **Apply Studio**. Wait for the row position to appear, then unload the launcher. Applying replaces the active Orchid Suite dashboard on that display and moves any active suite widgets from other displays.
4. Use the regular settings dashboard to edit **Home links** for all six Desk shortcuts, mixer apps, weather and theme. To switch back, load **Setup → Setup.ini**, choose a standard layout and click **Apply layout**. To remove Studio, switch back first and remove only the five Studio.ini variants, Setup/Studio.ini, Setup/Studio.lua and Work/System/StudioTemps.lua.

## Desk tabs

- **Week** shows the current week with today highlighted.
- **Quick links** uses the six labels and destinations from Home links.
- **Timer** starts with your Home focus duration. Choose 5, 25 or 50 minutes to reset the countdown to a preset. Start, pause, resume or reset it at any time. Switching tabs keeps the timer running. Refreshing or unloading Desk resets it.
- **Football** rotates through your [NFL and college favorites](../../README.md#choose-your-football-teams) every 10 seconds. The tab requests ESPN scoreboards every two minutes while open and shows upcoming kickoffs in local time. Set teams under Home controls and refresh the skin after changes.

## Placement

At 1920 × 1080, 100% Windows scaling and no taskbar on this monitor, the launcher uses 75% Rainmeter zoom. All panels occupy Y = 900 through 1079.

| Panel | X | Width | Height |
| --- | ---: | ---: | ---: |
| Player and visualizer | 0 | 420 | 180 |
| Volume mixer | 420 | 372 | 180 |
| System | 792 | 324 | 180 |
| Desk | 1116 | 474 | 180 |
| Local clock and weather | 1590 | 330 | 180 |

In **PowerToys → FancyZones**, duplicate your Canvas layout and create only the two app zones below. Apply it to the dashboard monitor and Shift-drag each window into place. Compared with aligned Home, the left zone gains 140 px and the right gains 40 px.

| Zone | X | Y | Width | Height |
| --- | ---: | ---: | ---: | ---: |
| Browser | 0 | 0 | 1120 | 900 |
| Chat or media | 1120 | 0 | 800 | 900 |

A 48 px bottom taskbar moves the row to Y = 852. Set both app heights to 852 in that case. The launcher fits the available width and reserves the Windows work area. At other sizes, use its reported logical Y and your editor's units.

## Quick check

Play a track, click the timeline and watch the spectrum. Scroll down over the timeline to rewind by 5% or up to advance by 5%. The current Windows media session must support seeking. Drag a mixer slider and check that the thumb follows the pointer. Switch Desk between Week, Quick links, Timer and Football. Start a timer, switch to Football and return to check that the countdown continued. Verify that Quick links uses your Home labels and destinations. Check that the clock stays clear of the weather text.

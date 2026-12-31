# Studio for 1080p

Studio puts the player, mixer, system monitor, Desk and clock in a single 180 px row. It adds a separate launcher, so you can keep your current Home layout. The player includes cover art, playback controls, a seek bar and a 48-band visualizer. The mixer has five independent sliders.

Install Rainmeter 5 and Orchid Suite 2.2 before adding this layout. Your existing settings carry over.

[**Install OrchidSuite-Studio-1080p.rmskin**](https://github.com/DTA-Projects/Orchid-Suite/raw/refs/heads/main/custom/Studio-1080p/OrchidSuite-Studio-1080p.rmskin) | [Get the base suite](../../docs/stable/README.md#download-and-install)

## Install and switch

1. Install [Orchid Suite 2.2](../../docs/stable/README.md#download-and-install) and follow the [Home helper instructions](../../docs/stable/troubleshooting.md#entertainment-setup) for Mixer and Hardware. Studio starts the existing Sensors.ps1 reader without loading the Hardware strip. CPU and GPU temperatures appear in °C alongside utilization. Enable monitoring in MSI Afterburner or HWiNFO Gadget. Missing readings and samples older than five seconds show `--`.
2. Double-click the downloaded `.rmskin` and choose **Install**. This adds five Studio variants, a temperature script and a launcher. For manual installation, merge the adjacent `OrchidSuite` folder into your Rainmeter Skins directory instead.
3. In Rainmeter, choose **Refresh all** and load **OrchidSuite → Setup → Studio.ini**. Move the launcher to the target display and click **Apply Studio**. Wait for the row position to appear, then unload the launcher. Applying replaces the active Orchid Suite dashboard on that display and moves any active suite widgets from other displays.
4. Use the regular settings dashboard to edit **Home links** for all six Desk shortcuts, mixer apps, weather and theme. To switch back, load **Setup → Setup.ini**, choose a standard layout and click **Apply layout**. To remove Studio, switch back first and remove only the five Studio.ini variants, Setup/Studio.ini, Setup/Studio.lua and Work/System/StudioTemps.lua.

## Desk tabs

- **Week** shows the current week with today highlighted.
- **Quick links** uses the six labels and destinations from Home links.
- **Timer** starts with your Home focus duration. Choose 5, 25 or 50 minutes to reset the countdown to a preset. Start, pause, resume or reset it at any time. Switching tabs keeps the timer running. Refreshing or unloading Desk resets it.
- **Football** rotates through your [NFL and college favorites](../../docs/stable/customization.md#choose-your-football-teams) every 10 seconds. The tab requests ESPN scoreboards every two minutes while open and shows upcoming kickoffs in local time. Set teams under Home controls and refresh the skin after changes.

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

- **Player**. Play a track that supports seeking. Check that the spectrum responds. Click the timeline, then scroll down to rewind 5% or up to advance 5%.
- **Mixer**. Drag a slider and check that the thumb follows the pointer.
- **Desk**. Start a timer, switch to Football and return to Timer. The countdown should have continued. Open Week and check that Quick links uses your Home labels and destinations.
- **Clock**. Check that the time and weather don’t overlap.

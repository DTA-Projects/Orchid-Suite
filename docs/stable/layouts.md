# Orchid Suite 2.2 — layouts and placement

[Introduction](../../README.md) · [Previous: Installation](README.md) · [Next: Customization](customization.md)

Finish [installation and verification](README.md#verify-your-installation) before changing window placement. The dashboard layout and FancyZones window arrangement are independent; you can use Rainmeter without PowerToys.

## Layouts and themes

| Layout | Best fit | Default widgets |
|---|---|---|
| Home | Media and chat, including 1080p and 4K | Music, Mixer, Hardware, Clock/Weather and one strip. A second strip is optional. |
| Compact Home | Laptop media controls | Quick Links from Home links, Hardware, Music and Mixer |
| Compact Work | Laptop reference tools | Clock/Weather and Desk with the Work links, calendar and scratchpad |
| Work | Wide dashboard below three windows | Clock, Time, Desk and System |

**Compact Home** centers shortcuts, hardware and audio controls below your windows.

![Compact Home with Quick Links above the hardware strip, player and mixer](../../screenshots/compact-home.png)

**Compact Work** pairs the local clock with a tabbed planner.

![Compact Work with a clock and the current week](../../screenshots/compact-work.png)

**Work** adds UTC, time zones and system stats in a single row.

![Work with local time, UTC, four US time zones, a weekly calendar and system usage](../../screenshots/work.png)

<details>
<summary>Compare Home in Dark, Glacier and Ember</summary>

The first screenshot in the [stable 2.2 guide](../../README.md#stable-22-guide) shows the same layout in Orchid. Switch themes in **Settings dashboard > General**.

**Dark**

![Home with black panels and gray controls](../../screenshots/home-dark.png)

**Glacier**

![Home with navy panels and cyan controls](../../screenshots/home-glacier.png)

**Ember**

![Home with dark brown panels and orange controls](../../screenshots/home-ember.png)

</details>

Each Apply replaces the active OrchidSuite dashboard on one monitor. It unloads unselected OrchidSuite panels. Other suites stay open. Each layout remembers its own widget switches. Taskbar mode, resolution and widget size are shared. Compact Home, Compact Work and Work show a schematic preview with disabled widgets dimmed. Compact layouts center a single remaining bottom panel. Home and Work can leave empty slots. The universal package includes the Home helpers even for Work, but only loading Hardware or Mixer starts them.

## Taskbar and sizing

| Setup choice | Placement |
|---|---|
| **Auto** (default) | Use the Windows work area of the selected monitor. Handles a taskbar on every display, just the primary, or no reserved space. Auto-hide follows the area Windows reports. |
| **Reserve space** | Respect the work area and leave at least 48 logical pixels at the bottom. Useful for a taskbar that slides into view. A visible bottom taskbar already using that space counts toward the 48. |
| **Full display** | Use the whole monitor. A visible taskbar can cover the widgets. |

These choices only position widgets. To change Windows itself, open **Settings > Personalization > Taskbar > Taskbar behaviors**. Setup saves `TaskbarMode=Auto`, `Reserve` or `Full` in `@Resources\Settings.inc`.

Leave **Resolution** on Auto for the detected monitor. Click or scroll to cap the layout at a smaller physical resolution. **Widget size** adjusts from 50% to 100% of the fitted size. Compact Home and Compact Work cap automatic zoom at 100% before applying this setting. They shrink on smaller screens and stay centered at the bottom. Windows DPI scaling still applies. Full Home and Work continue to scale up.

On a 1920 x 1080 display at 100% DPI with no taskbar, the default Compact Home dashboard is 1120 x 320 at (400, 760). Compact Work is 1280 x 240 at (320, 840). If you reduced Widget size to compensate for oversized panels in 2.1, set it back to 100% and click **Apply layout**.

Neither control changes Windows resolution. Rainmeter uses [logical display coordinates](https://docs.rainmeter.net/manual/variables/built-in-variables/) and [skin zoom](https://docs.rainmeter.net/manual/arranging-skins/) in whole percentages. At fractional sizes a small centered margin or pixel seam is possible. If Setup or Settings is too tall, reduce that skin's zoom from its context menu.

The [window layout tables](#window-layout) below are full-screen examples. For a bottom taskbar, subtract the reserved height from window heights and widget Y positions in the same units. For example, a 48 px taskbar on 1080p at 100% moves the Home strip from Y 760 to 712. The two app zones become 1120 x 712 and 800 x 852. Setup reports the highest widget's Y in logical pixels. FancyZones remains manual.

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

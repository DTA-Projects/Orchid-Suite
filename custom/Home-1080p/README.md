# Home 1080p • aligned clock and interactive playback

[**Install OrchidSuite-AlignedHome-1080p.rmskin**](https://github.com/DTA-Projects/Orchid-Suite/raw/refs/heads/main/custom/Home-1080p/OrchidSuite-AlignedHome-1080p.rmskin) | [Get the base suite](../../README.md#download-and-install)

**Requires Orchid Suite 2.2 and Rainmeter 5.** This add-on merges into the installed suite and leaves your settings in place.

An optional overlay for Orchid Suite 2.2 on a 1920 × 1080 display at 100% scaling with no reserved taskbar. The three files under OrchidSuite replace the matching files in an existing installation. Keep this custom folder outside the main source skin so standard packages stay unchanged.

## Install

1. Back up the installed OrchidSuite folder outside Rainmeter's Skins directory. If you use another version, compare the three files before replacing them.
2. Double-click the downloaded `.rmskin` and choose **Install**. This replaces `Music/Music.ini`, `ClockWeather/ClockWeather.ini` and `Setup/Layout.lua`. For manual installation, merge the adjacent `OrchidSuite` folder into your Rainmeter Skins directory instead.
3. Choose **Refresh all** in Rainmeter and open **OrchidSuite → Setup → Setup.ini** on the second monitor. Choose Home, Full taskbar mode and 100% widget size. Enable Music, Mixer, Hardware, Clock + weather and the main strip. Set Main to QuickLinks and disable the extra strip. Choose **Apply layout**. Use Orchid for the pictured colors.
4. Update FancyZones below. The adjusted Home clock height also scales if you later switch resolutions. Compact Home uses the same interactive Music skin.

## FancyZones

In PowerToys, open the FancyZones layout editor on the second display. Duplicate the existing Canvas layout if you want to keep the original. Use two zones with no gaps. Coordinates start at the upper left of this display.

| App zone | X | Y | Width | Old height | New height |
| --- | ---: | ---: | ---: | ---: | ---: |
| Left, Firefox / YouTube | 0 | 0 | 1120 | 760 | 760 |
| Right, ChatGPT / Discord / Spotify | 1120 | 0 | 800 | 900 | 860 |

Raise only the bottom edge of the right zone by 40 px. Save and apply, then Shift-drag each app back into its zone. If an app restores at its previous height, re-snap it and close it at the new size.

The following rectangles belong to Rainmeter. Leave them outside the two app zones.

| Widget | X | Y | Width | Height |
| --- | ---: | ---: | ---: | ---: |
| Quick Links | 0 | 760 | 1120 | 50 |
| Hardware | 0 | 810 | 1120 | 50 |
| Music | 0 | 860 | 624 | 220 |
| Mixer | 624 | 860 | 496 | 220 |
| Clock and weather | 1120 | 860 | 800 | 220 |

## Check playback and placement

Play a seekable song or video. Click halfway along the bar to jump to the midpoint, then click near the start to rewind. Scroll down over the timeline to rewind by 5% or up to advance by 5%. The 4 px line has a 22 px click area. Rainmeter sends a percentage to the Windows-selected media session. The app or site must accept seeking. See [Rainmeter NowPlaying](https://docs.rainmeter.net/manual/measures/nowplaying/).

Confirm all three bottom panels start at Y = 860 and end at the bottom of the display. To undo, restore the three original files, refresh Rainmeter, reapply Home and restore the right zone to 800 × 900.

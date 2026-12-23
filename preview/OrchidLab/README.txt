Orchid Lab   /   3.0.0-alpha.13
Fluent Asymmetric Home prototype for Rainmeter 5 on Windows 11
DTA-Projects   https://github.com/DTA-Projects/Orchid-Suite
Adapted from Orchid Suite 2.2 and Studio. Source included under GPL-3.0-only.

Clock update
For Alpha 12 unload Clock, replace Clock.ini and Calendar.lua together in
OrchidLab\Clock and reload Clock.ini. Leave @Resources and Home.inc in place.
For a full install unload the old OrchidLab widgets, then use the installer.
It requests the player only. Load Clock from Manage Rainmeter.

Today shows the local week. Click the date for Month, time for Timer, and
weather for Forecast. The bottom tabs are always available. Use the arrows
to browse months and click the month title to return to the current month.

Choose a preset, or use + and - or scroll on the digits to set 1-599 minutes.
Start, pause and resume work across tabs. Reset before changing modes or
duration while a session is in progress. The timer tab shows elapsed or
remaining time. Done! is a visual alert only. Refreshing or unloading Clock
clears the session. Timers use the system clock and include time asleep.

Mixer preview
The mixer is unchanged from Alpha 12.

Click the output name for Windows Sound. Right-click Mixer for per-app Windows
volume controls or to show or hide activity. Activity starts off on a fresh
install. When enabled, a thin bar beneath each slider shows sampled peak levels
and audio polling increases from twice to five times a second. Compare CPU
usage with the same track. Master shows the default output. Apps can use other
devices. Device names are shortened and limited to plain ASCII. Unavailable
names fall back to Windows audio. Icons identify audio roles. Dim rows are
inactive. The helper exits after missed widget updates. Refresh to resume.

Home on a 1920 x 1080 monitor, 100% scaling and zoom, no secondary taskbar
1. Drag the player flush to the bottom-left corner of the target display.
2. Right-click it and choose Arrange Home 1080p. This loads the other widgets,
   starts the mixer's local PowerShell helper and positions the panels relative
   to the player. Repeat after moving the player. No other apps are moved.
   To try only the new panels, choose Load Performance and Clock and place
   them manually. They also load independently through Manage Rainmeter.
3. If needed, use these monitor-local coordinates (x,y), in pixels:
   Player (0,760) 600 x 320           Mixer (600,760) 520 x 320
   Performance (1120,860) 440 x 220   Clock (1560,860) 360 x 220
   Optional FancyZones Canvas: Firefox (0,0) 1120 x 760; Discord (1120,0) 800 x 860.
   Temporarily unload overlapping 2.2 panels. The installer leaves 2.2 intact.

Performance
CPU and GPU load and temperature use MSI Afterburner first when enabled.
If no supported readings are available, the reader tries HWiNFO Gadget.
Windows supplies missing CPU and busiest GPU engine load. AB + Win or HW + Win
indicates mixed sources. Missing temperatures show dashes. Stale readings
expire after five seconds. Denied indicates restricted shared memory access.
Use Windows counters turns off the reader. RAM and network stay on Windows.
Keep OrchidReadings.txt and mixer state files private.

Clock and weather
The calendar highlights today in the local Monday-Sunday week. Right-click
Clock > Edit weather and clock settings. Set Clock24=1 for 24-hour time. Weather starts
disabled. To opt in, fill in City, Latitude and Longitude using decimal
coordinates and set WeatherOff=0. Celsius=1 selects Celsius. Save, then
right-click Clock > Apply Home settings. The clock sends coordinates to Open-Meteo
for a five-day forecast every 15 minutes while enabled. Attribution links to https://open-meteo.com/.
Use approximate city coordinates. Clear private data before sharing Home.inc.

Alpha 7 - Twin Bloom and custom idle art
Right-click the player and choose Artwork - Edit image path. In the file,
set IdleArtwork=C:\Pictures\Orchid.jpg using your own full local path.
Use a PNG or JPEG stored outside the skin folder. Save, then right-click
the player and choose Artwork - Apply custom image. Stop or close the media
session to see it. Paused songs keep their own cover, as do playing songs.
Artwork - Use Twin Bloom restores the default emblem without erasing the path.
Blank or unreadable paths fall back to the emblem. If necessary try a simple
local path with no special characters. The picture is not copied or uploaded.
Remove personal paths from Artwork.inc before sharing your installed folder.

Player features
Cover art fits the whole square with no clipping, including wide thumbnails.
Long titles pause at either end and scroll back. Click or scroll on the progress
bar to seek. The marker indicates position. Seeking depends on the current app.

Right-click the player to choose Idle - Ambient, Static or Hidden. This choice
is local. Ambient slowly animates when paused, stopped or silent. Static holds
a decorative frame. Hidden clears the visualizer when idle. Off disables it
even during playback. Aurora is the default. The idle motion for all three
styles uses the quiet Aurora ribbons. The active style resumes on playback.
No-session and paused states take priority over unrelated desktop sounds.
During playback the visualizer still reads the full Windows output.
If a player doesn't publish its media state, it may appear idle.

Testing Aurora
Start at your normal listening level. Scroll on the Aurora label to select Soft,
Live (default) or Bold. Click to change styles. You can also set Response to
1, 2 or 3 in Player.ini and refresh. These options change visuals only.
Compare the same 15 seconds of quiet and loud playback, including a sudden hit.
Look for ribbons that swell and settle without staying pinned to the edges.
The shared FFT uses a faster attack and release, so check Prism and Silk too.
Volume is never changed by the visualizer.

Try it
1. Open the .rmskin and leave Load included skins checked. For manual installation,
   copy only OrchidLab from the ZIP into your Rainmeter Skins folder, refresh all,
   and load OrchidLab > Player > Player.ini. Choose one installation method.
2. Drag the player by its background. Play media in an app that reports a Windows
   media session. Use Previous, Play/Pause, Next and the seek bar. Seeking depends
   on the app.
3. Click the Aurora label to cycle through Prism, Silk, Off and Aurora. The choice is saved
   locally. The default Windows output feeds 48 frequency bands. Other sounds can
   contribute during playback. See idle options above.
   Off skips animation but the audio measures still run.
4. Optional mixer: right-click the player and choose Load audio mixer. This starts
   Mixer/Mixer.ps1, which compiles the included OrchidCore.cs locally and controls
   real Windows volume. Review both before loading. Leave the mixer unloaded if
   your policy blocks scripts. Do not change policy to run this preview.
5. Click or drag a track, or scroll it for two-point changes. Press the speaker to mute
   or restore. Start at a comfortable low volume. Inactive rows are dimmed.
   Change MixerApp1 through MixerApp3 in @Resources/Settings.inc then refresh the
   mixer. Use process names without .exe. The game slot follows the 2.2 detector.
   The helper writes Levels.txt and Request.txt in Mixer. Keep these local.

Check before reporting a problem
Try a quiet passage and a loud one. Watch for clipped peaks, idle movement,
missing artwork, and any input lag. Check Rainmeter > About > Log for errors.
Compare Rainmeter CPU use for each style and Off under the same conditions.
The player is a native Shape/Lua interpretation of the concept. Dynamic album
colors, full layout automation, and Work are outside this alpha.

Remove
Unload all OrchidLab skins. Remove only the OrchidLab folder from Skins.
Volume changes persist in Windows. Restore any changed levels with the mixer.



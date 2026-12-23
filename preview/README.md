# Orchid Suite 3.0 Alpha 13

[3.0 Alpha 13 installer](https://github.com/DTA-Projects/Orchid-Suite/raw/refs/heads/main/downloads/OrchidLab-3.0.0-alpha.13.rmskin) · [Manual ZIP](https://github.com/DTA-Projects/Orchid-Suite/raw/refs/heads/main/downloads/OrchidLab-3.0.0-alpha.13.zip)

This Home preview uses a separate `OrchidLab` folder. Keep 2.2 installed if you use Work. Unload any overlapping widgets before trying the preview. Skip Alpha 9, which caused a startup hang during testing.

## Set up the dashboard

1. Install with Rainmeter 5 on Windows 11. Leave **Load included skins** checked to start the player.
2. On a 1920 × 1080 display at 100% scaling without a taskbar, drag the player to the lower left. Right-click it and select **Arrange Home 1080p**. For other displays, load individual panels under **Manage Rainmeter → OrchidLab**.
3. Select the visualizer name to cycle through Aurora, Prism, Silk and Off. Use the player menu to change the idle artwork.
4. Right-click Mixer to enable audio activity. Click the output name to open Windows Sound. The mixer controls actual Windows volume and uses a local PowerShell helper that compiles the included C# source.
5. Performance starts with Windows counters. To add temperatures, enable CPU and GPU monitoring in MSI Afterburner, then right-click Performance and select **Enable Afterburner**. This starts a second local PowerShell reader. Leave these features unloaded if scripts are restricted.
6. Use the clock tabs for the monthly calendar, five-day forecast and timer. Weather is off by default. Right-click Clock, choose **Edit weather and clock settings**, enter your city and approximate decimal coordinates, set `WeatherOff=0`, save and choose **Apply Home settings**. This sends coordinates to [Open-Meteo](https://open-meteo.com/) every 15 minutes.

The timer gives a visual alert and resets on refresh. After sleep, refresh any panel whose helper stopped. To remove the preview, unload the four skins, allow ten seconds for helper shutdown, then remove only the installed `OrchidLab` folder.

[Detailed setup and troubleshooting](OrchidLab/README.txt) · [Source](OrchidLab/)

## Build from source

With Python 3.10 or newer, run `python verify.py` from `preview/OrchidLab`. It builds the installer and ZIP, checks the package contents and runs calendar, timer and weather model checks. Use the packaged ZIP for manual installs so the Rainmeter configuration files have the correct encoding.

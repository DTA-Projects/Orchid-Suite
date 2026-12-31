# Changelog

## 3.0.0 Alpha 13 — Preview (OrchidLab)

This is a separate preview package, not a stable replacement. See the [preview guide](preview/README.md) for requirements and installation.

- Four independent Home widgets: Player, Mixer, Performance and Clock.
- Alpha 13 updates the Clock, with local week/month views, forecast and timer; the Mixer is unchanged from Alpha 12.
- Weather starts disabled; optional helper features and manual placement are documented in the preview guide.
- Full layout automation, Work and dynamic album colors are outside this alpha. Live compatibility beyond the documented reference arrangement remains to be verified.

## 2.2.0 — Universal Dashboard

Orchid Suite's first packaged GitHub release uses version **2.2** in the Rainmeter installer.

### Getting started

Install [Rainmeter 5.0 or newer](https://www.rainmeter.net/changes-5.0/) on Windows 11. Download **OrchidSuite.rmskin** and leave **Load included skins** checked. For manual installation use **OrchidSuite.zip**. Back up your settings before upgrading.

### What's new

- Choose your display and layout in the welcome guide. Review your widget choices without launching them. **Apply layout** loads the selected widgets.
- Return to the guide by clicking the Orchid Suite title in Setup.
- Preview all four layouts and themes in the [illustrated guide](https://github.com/DTA-Projects/Orchid-Suite#readme).

### Included in this release

- One installer for Home, Compact Home, Compact Work and Work. Automatic sizing accounts for display scaling and taskbar space.
- A shared settings dashboard for themes, tooltips, weather, mixer apps and shortcuts. Weather starts off and football favorites start empty.
- Optional PowerShell helpers for Home hardware monitoring and audio mixing. Work layouts run without these helpers.

### Testing and limitations

- Live checks covered a clean Home installation at 1080p and the Work layout on a 4K monitor at 150% Windows scaling.
- Live testing on a 1366 × 768 laptop and an in-place upgrade with saved settings is still pending.
- Applying a layout replaces the current Orchid Suite dashboard. Configure application windows separately in FancyZones.

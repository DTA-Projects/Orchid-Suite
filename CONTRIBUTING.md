# Contributing to Orchid Suite

[Introduction](README.md)

## Documentation approach

Orchid's guides follow the spirit of [ModdingLinked](https://vivanewvegas.moddinglinked.com/intro.html): explain the intended experience and requirements first, then guide the reader through a working setup before introducing optional customization.

- Write for someone who has never installed a Rainmeter suite, without assuming they know its menu names or folder structure.
- Keep required steps in order; label optional features clearly and state what they change.
- Disclose external services, local scripts, permissions, known limitations and recovery steps where relevant.
- Use screenshots to demonstrate real steps and results, not to replace instructions. Keep examples free of private information.
- Keep stable instructions separate from preview instructions. Do not describe planned features as available.

## Add screenshots

1. Use public defaults and a clean desktop. Close personal apps, hide notifications, clear notes and avoid visible locations, teams, private links, accounts or workplace data. Use sample content for Work.
2. Choose a theme, refresh and close Setup. Press **Win + Shift + S**, select just the dashboard and save a PNG. Use the same crop for each theme. Review the image at full size.
3. Upload the PNG to the [screenshots folder](screenshots/). To replace an existing preview, keep its filename.
4. For a new image, add a relative image link with descriptive alt text near the corresponding section. Preview the README and check the image before committing.

## Rebuild downloads

From a clean Git checkout, review and commit the public skin sources first. Run `python tools/package.py` with Python 3.9+ and Git. The builder reads the OrchidSuite folder from `HEAD`, excluding uncommitted changes. Review both files in `downloads` before publishing.

Run `python tests/test_downloads.py` to check package contents and control spacing. With a Lua interpreter, run `lua tests/layout.lua` to check the welcome flow, profile migration, widget selection and placement.

The [preview build instructions](preview/#build-from-source) are separate. Do not replace stable packages with alpha files. Review version-specific changes and distinguish package checks from live Rainmeter testing.

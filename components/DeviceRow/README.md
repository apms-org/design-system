# DeviceRow

One device on your APM account, in the Devices card of Settings, Account and sync.

- The tile is the platform's own mark, in one color like the icon set: the Apple logo for macOS and iPhone (`brand-apple`), the Windows mark, the Android robot and Tux for Linux. Any other platform gets the `monitor` glyph. The second line starts with the platform's name, then `detail`: "Active 2m ago", "Added Mar 4".
- Mark the device you are on with `current` ("This device"). It has no actions; you sign out of it in the Account card instead.
- A device waiting for approval gets `pending`: a `warning` tile and badge, and Deny and Approve in `actions`. List pending devices first.
- Other devices carry a ⋯ menu (`IconButton` with `ellipsis` inside a `Menu`) holding Revoke, which asks first. A menu keeps one label from repeating down the list.
- Stack rows in a `flush` `Card`; the card draws the hairlines between them.

Props: `name`, `platform`, `detail`, `current`, `pending`, `actions`, `className`. `APM.platformInfo(platform)` gives the same mark and name alone, as `{icon, label}`. It looks at how the string starts, ignoring case: `mac`, `darwin` or `osx` is macOS, `win` is Windows, `linux` is Linux, `ios` or `iphone` is iPhone, `ipad` is iPad and `android` is Android. Anything else gives `monitor` and the string itself as the name.

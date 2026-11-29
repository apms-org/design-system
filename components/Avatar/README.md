# Avatar

A circle for a person or client: your APM account, team members, MCP clients.

- With `src` it shows the photo, cropped to the circle. Without one, or if the photo fails to load, it shows initials: the first and last word of `name` ("Maya Lee" → ML). An email works too: "maya.lee@example.com" gives ML.
- Account photos are 256×256 JPEG of 200 KB or less; the app shrinks an upload before it sends it.
- 40px in the Account card and the Edit profile dialog (72px there), 18px in the sidebar line. Pass `label` when the avatar is the only thing naming the person; otherwise it's decorative.
- In a `SettingRow`, pass it as `leading` in place of the icon tile.

Props: `name`, `src`, `size`, `tone`, `label`, `className`.

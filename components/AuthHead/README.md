# AuthHead

The head of an auth screen, inside an `AuthFrame`.

- With `mark` it is the app icon tile, a `display` title 24px under it and an optional line under that, and everything you pass as `children` follows in the same centered column: Welcome's choices, the lock form. Use it once per window.
- `halo` adds the soft breathing glow behind the icon on the lock screen. `open` plays the unlock: the bird flies up and out of its tile while the title and the form fade and blur away, then the vault fades in.
- `pulse` makes the icon breathe while APM starts. Pass no title then.
- With `icon` instead it is a 44px tile, a `title-1` and a line, for the screens that hold a form in an `AuthCard`: "Open a vault", "Recover your vault", "Sign in to your APM account". `children` follow it as separate rows of the column.
- Titles lead with the verb where there is one, in sentence case: "Unlock your vault", "Recover your vault".

Props: `mark`, `markSize` (64), `halo`, `open`, `pulse`, `icon`, `title`, `description`, `children`, `className`.

# AuthFrame

The full-window frame for every screen you see before the vault opens: Unlock your vault, Welcome to APM, Open a vault, Recover your vault, Sign in to your APM account, and the boot screen.

- One centered column, 360px wide, over a soft `accent` glow and a faint grid that fades out toward the edges. `wide` makes the column 520px for a form in an `AuthCard`.
- `footer` sits at the bottom right in `caption` text: "More options" and the theme button on the lock screen, "Documentation" on Welcome. Put `AuthLink` with `size="sm"` there.
- The column's children rise 6px into place one after another, 40ms apart. With reduced motion they simply appear.
- In the desktop app the frame is the window's drag region; its column and footer are not.
- `bare` drops the glow, the grid and the column's padding, for the boot screen and a fatal error: just the content, centered.

Props: `children`, `footer`, `wide`, `grid` (default true), `bare`, `className`.

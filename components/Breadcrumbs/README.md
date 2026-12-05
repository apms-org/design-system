# Breadcrumbs

Where the open item sits: the levels above it, each an icon and a name, then the item itself.

- A level with `onClick` is a button that goes back to that list ("Logins" opens the Logins filter). A level without one is plain text, for a mode such as "Editing" or "Trash".
- `accent` tints a level's icon, so a mode like Editing reads at a glance.
- The current item is `text` at medium weight and truncates with an ellipsis; earlier levels never wrap.
- Use it inside a `PaneBar`. Keep it to one or two levels.

Props: `items` (`{label, icon, onClick, accent}`), `current`, `label` (the landmark name, "Breadcrumb"), `className`.

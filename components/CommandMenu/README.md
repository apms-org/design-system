# CommandMenu

The ⌘K palette: jump to any item or run any action by typing.

- Groups: items first, then actions, then settings. Items show their tile; actions show an icon and shortcut.
- Matches by prefix, then substring, then fuzzy. Arrow keys move, Enter runs, Esc closes.
- Every screen and action in APM is reachable from here.

Props: `open`, `onClose`, `groups` (`{label, limit, idleLimit, items: [{id, label, hint, icon, tile, kbd, keywords, onSelect}]}`; `limit` caps a group while you type, default 8, and `idleLimit` before you type, default `limit` or 6), `placeholder`, `layer`, `defaultQuery`.

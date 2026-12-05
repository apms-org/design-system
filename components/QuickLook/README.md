# QuickLook

A translucent preview of one item over everything, the way Finder's Quick Look works: press Space on a row to open it, Space or Esc to close it.

- The head shows the type icon, the item's name and its type and space ("Login · Work"), with Close at the end.
- The body is a preview, never the full item: a note's first lines, a live `TotpCode`, an image, up to six fields in a `KeyValueList` with secrets masked.
- The foot says how to close it and offers Open item.
- The panel is `surface` at 86% over a 40px blur, 520px wide at most. Clicking outside closes it.
- The app runs the motion: the panel grows out of the row it came from and shrinks back into it. `ref` is the panel and `scrimRef` the scrim, for the Web Animations API; `closing` stops clicks while it leaves.

Props: `icon`, `title`, `subtitle`, `footer`, `onClose`, `closing`, `label` (defaults to "Quick Look: " and the title), `scrimRef`, `children`, `className`.

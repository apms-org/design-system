# ListHeader

The head of a list pane: the list's name with how many items it holds, the pane's actions, and the search under them.

- The title is the current filter ("All items", "Logins", "Trash") at 15px semibold; the count follows it in `text-tertiary` tabular numerals.
- `actions` sit on the right, 4px apart: a sort `Menu` and New, or Empty on Trash. `leading` goes before the title, for the phone's menu button.
- The title starts 18px in and the search field 8px in, matching rows in a list padded 8px: the field's edges line up with the rows, and the title with the rows' icons.
- `search` is a `SearchField` on its own row under the head. Name what it searches in the placeholder ("Search logins, 4 items").
- The head is one `--titlebar` row, so it lines up with the `PaneBar` of the detail pane next to it.

Props: `title`, `count`, `leading`, `actions`, `search`, `className`.

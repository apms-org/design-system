# FindingRow

One item with everything Watchtower found wrong with it: the item tile, its name, a `Severity` chip per kind of problem, and the score points fixing it brings back.

- One row per item, never one per problem. An item that is weak, reused and old shows once, with three chips.
- Label each chip with the kind's name from pm ("Weak", "Breached", "Reused"), the same words as the filter chips above the list, and tone it by the worst problem of that kind. The exact wording ("Easy to guess", "Found in a data breach") belongs in the drawer.
- Sort rows by `impact`, biggest first, so the list reads as "Fix these first". The number is plain text, not mono.
- `subtitle` is optional context that ties rows together, such as the space when every space is shown.
- `dismissed` mutes the row and adds a Dismissed badge. Show dismissed rows only when asked.
- The whole row opens the item in a `Drawer` of `FixStep`s; fixes live there, not on the row.

Props: `title`, `subtitle`, `name`, `letter`, `icon`, `src`, `solid` (an ink tile, as in `ItemIcon`), `issues` (`{label, severity}`), `impact`, `dismissed`, `active`, `onClick`.

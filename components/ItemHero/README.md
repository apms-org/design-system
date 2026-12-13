# ItemHero

The head of an open item: its `ItemIcon` at `lg`, the title, a row of badges and a line for identifiers under them.

- `badges` holds the item's type, space and status `Badge`s in that order: Login, Work, 2FA on, Passkey.
- Children go on the last line: the `Identifier` and the `Command` that fetches the item with pm.
- The title is `title-1` and breaks anywhere, so a long name never pushes the layout wider. Pass an element instead (an input) to edit the title in place.

- `stacked` puts plain badges on their own row and children on the row under it, instead of one row of pill badges. The item editor uses it.

Props: `icon`, `title`, `badges`, `children`, `stacked`, `className`.

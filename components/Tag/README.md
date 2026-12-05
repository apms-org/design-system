# Tag

A small rounded token for a value the person added: a space name in setup, a tag on an item. It can be removed, fixed in place, or offered as a dashed suggestion to add.

- With `onRemove` it shows an x button that removes it. The button reads "Remove Family" to screen readers, or `removeLabel` when the label is not plain text.
- `fixed` is for the one that always stays, like the Default space: no x, a quieter outline, usually with an `icon` ("layers").
- With `onAdd` it is a dashed button with a plus that adds the suggestion ("Homelab", "Clients"). Hide a suggestion once it has been added.
- Removable tags pop in as they are added. Put them in a wrapping row with 6px gaps, and put suggestions in their own row below the input that adds new ones.
- For filters and presets, use `Chip`. For a read-only label on an item, use `Badge`.

Props: `children`, `icon`, `onRemove`, `removeLabel`, `onAdd`, `fixed`, `className`.

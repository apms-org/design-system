# Spinner

A small ring that turns while something is working and you can't say how far it has got.

- A faint ring with one bright quarter, in `currentColor`, turning every 0.7s. It takes the color of the text next to it.
- `size` defaults to 14. `Button` uses it at the icon size (14 in `sm`, 16 otherwise) while `loading`, `PasswordInput` at 14 while `busy`, and `FileDrop` at 16 in place of its icon.
- Always pair it with words that say what is happening: "Checking your vault…", "Waiting for APM". The ring is hidden from screen readers, so the words or the control's busy state carry the meaning.
- Pass `label` to get the loading line: the spinner and its words in `text-secondary` at 13px, announced as a status. `block` gives it a line of its own with 32px above and below, for a page or section that is still loading. `stacked` puts the words under the spinner, for a square slot like the link code.
- When you know how much is done, use `Progress` or `SyncProgress` instead.
- Inside a button, use `Button` with `loading`: the spinner covers the label, but the button keeps its width and its name for screen readers. Never put a spinner in an otherwise empty button.

Props: `size` (px, default 14), `label`, `block`, `stacked`, `className`.

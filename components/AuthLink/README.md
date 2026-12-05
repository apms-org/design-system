# AuthLink

A quiet pill-shaped link on an auth screen.

- Default size: "Back to Personal vault" under Welcome's choices, and the vault's name under the lock title, where `dot` adds a `success` dot that says the file is there ("Personal vault · 21 items"). The leading icon turns `accent` on hover.
- `size="sm"` is for the `AuthFrame` footer: "More options" with a chevron that turns over while its menu is open, and "Documentation".
- Pass `href` for a link that leaves the app; otherwise it is a button. Long names end in an ellipsis.

Props: `icon`, `iconRight`, `dot`, `size` (`md` or `sm`), `href`, `children`, `className`, plus any button or link attribute (`title`, `onClick`, `target`).

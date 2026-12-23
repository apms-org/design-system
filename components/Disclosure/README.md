# Disclosure

One line that opens to show what most people never need: raw parameters, a rarely changed option, the `pm` commands.

- Use it when a card has one common choice and some technical detail. Show the choice, tuck the detail in here. Never hide something a person must read or act on.
- Name it for what it holds: "Advanced" for extra settings, "Details" for facts. `summary` says what is in use, in `mono-small` at the right end ("Argon2id · AES-256-GCM"), so people who care can check without opening it.
- As the last child of a `Card` it fills the bottom edge to edge, and `SettingRow`s inside it line up with the card. Anywhere else it has no side padding.
- One per card, closed by default. Don't put one inside another.
- It is a native `details` element: Enter and Space open it, and find in page opens it when the match is inside.

Props: `title` (default "Advanced"), `summary`, `defaultOpen`, `children`, `className`.

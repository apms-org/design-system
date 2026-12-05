# MetaLine

One quiet line of facts at the foot of an item: when it was created and changed, its earlier versions, its trust score.

- 12px `text-tertiary`, wrapping with 16px between facts. Write each fact as a short phrase: "Created Nov 29, 2026", "Modified 3 hours ago".
- A fact that opens something is a `Button variant="link"` with a 12px icon ("1 earlier version").
- Keep it to facts. Actions belong in the `PaneBar`.

Props: `children`, `className`.

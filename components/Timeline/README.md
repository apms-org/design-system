# Timeline

A history, newest first: a rail down the left with one dot per entry. The vault's commits in History and an item's versions use it, both as expandable entries.

- Mark the newest entry `current`: its dot fills solid in `text`, same size as the others, no ring or accent (HEAD, Current version).
- A static entry has a `title`, optional `meta` under it in `text-tertiary`, and an `aside` on the right, such as the date. Its text is inset 10px, the same as a summary row's, so a static "Current version" can head a list of expandable versions.
- An expandable entry has a `summary` instead: a full-width row (action badge, note, hash, time, signature) that opens a detail card with `onToggle`. The card holds the children and puts `actions` at its foot over a hairline. The open entry's dot turns `text`.
- The rail starts and ends at the first and last dots, and disappears when there is one entry.

Props: `children`, `className`. TimelineItem props: `current`, `title`, `meta`, `aside`, `summary`, `open`, `onToggle`, `actions`, `children`, `className`.

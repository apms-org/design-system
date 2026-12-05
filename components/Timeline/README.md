# Timeline

A history, newest first: a rail down the left with one dot per entry. The vault's commits in History and an item's earlier versions use it.

- Mark the newest entry `current`: its dot fills with `accent` and gets a soft ring (HEAD, Current version).
- A static entry has a `title` (the time, or "Current version"), `meta` under it in `text-tertiary` ("Changed password, two-factor code") and an `aside` on the right, such as a Restore button or a "Now" badge. Children go under the text, like `DiffRow`s.
- An expandable entry has a `summary` instead: a full-width row (action badge, note, hash, time, signature) that opens a detail card with `onToggle`. The card holds the children and puts `actions` at its foot over a hairline. The open entry's dot turns `text`.
- The rail starts and ends at the first and last dots, and disappears when there is one entry.

Props: `children`, `className`. TimelineItem props: `current`, `title`, `meta`, `aside`, `summary`, `open`, `onToggle`, `actions`, `children`, `className`.

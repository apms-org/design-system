# Toast

Confirmation that an action happened, centered at the bottom of the window.

- Every copy shows one. Secrets pass `countdown` (30): the ring drains and the text reads "Clears in 30s", matching when APM wipes the clipboard.
- Keep the title to the action in past tense: "Copied password", "Item saved", "Vault locked".
- One toast at a time; a new one replaces the old.
- The app keeps one slot for it, 24px above the bottom edge and centered in the window, not in a pane. In the phone layout (phones, and windows under 720px wide) the toast spans the width, 12px from each edge, and sits just above the tab bar.
- `warning` is for something to look at, not a failure: "3 wrong passwords since your last unlock", with an action that goes there.

Props: `title`, `description`, `tone` (`success`, `neutral`, `warning`, `danger`), `icon`, `countdown`, `onDone`, `action`.

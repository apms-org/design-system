# SyncProgress

How far a sync has got, while it runs: a bar and "Receiving 120 of 480" or "Sending 3 of 3".

- pm sends `progress: {phase, done, total}` in the sync status only while it syncs. `pull` reads as Receiving, `push` as Sending.
- `total` 0 means pm doesn't know the count yet: the bar runs indeterminate and the text says "Receiving changes".
- Put it under a `SyncStatus` row title in place of the description, and on the first sync of a new device. While it runs, Sync now stays visible but disabled with its normal label. Never a spinner in an empty button.
- Digits are tabular so the count doesn't jitter. The text is a polite live region.

Props: `phase` (`pull`, `push`), `done`, `total`, `className`. `APM.syncProgressText(progress)` gives the words alone, for the sidebar.

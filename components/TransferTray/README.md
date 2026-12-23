# TransferTray

Files on their way in, in the bottom-right corner while you keep working, like the upload list of Google Drive and Proton Drive.

- The title says where the batch stands: "Adding 3 of 7 files", "Added 7 files", "2 files weren't added". `detail` gives the one reason that covers them all ("APM Cloud storage is full (500 MB). Delete files to make room.").
- Each item has a `state`: `waiting`, `active` (a ring that fills with `progress`, or a spinner without one), `done` (a `success` check) or `failed` (its `detail` in `danger`, with Retry as its `action`). List failed files first.
- A batch that went in whole leaves by itself after 4 seconds. One with failures stays until it is closed.
- It floats over every view, under dialogs and the viewer. Toasts sit bottom-center, so the two never meet.

Props: `title`, `detail`, `progress` (0 to 1 for the whole batch), `items` (`{id, name, type, thumb, state, detail, progress, action}`), `actions`, `open`, `onToggle`, `onClose`, `layer`, `className`.

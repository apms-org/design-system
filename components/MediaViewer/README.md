# MediaViewer

One file over the whole window, the way Photos and Google Photos open a picture.

- The viewer is dark in both themes, so a picture keeps its own contrast. The file sits between the top bar and the filmstrip and is never covered. Zooming lets it run under both.
- The top bar holds Close, the file's name with "3 of 12 · JPG · 2.4 MB", Zoom out and Zoom in for images, Info, then the app's own `actions` (Export, ⋯).
- `placeholder` is the thumbnail. It stands in at full size, blurred, while the file is fetched and decrypted, then the real picture fades in over it. After 350ms a `Spinner` joins it.
- `strip` is the filmstrip: every file of the current list, the open one (`current`) at its full shape with a white ring. `onGo(id)` opens another. It hides while zoomed and with a single file.
- Previous and next are round buttons halfway down each side; ← and → do the same.
- Images zoom with + and −, a pinch or ⌘ scroll, and a double-click; dragging pans while zoomed and 0 resets. Video and audio play in `MediaPlayer`: Space or K plays and pauses, J and L skip 10 seconds, M mutes.
- I or the Info button opens a 320px panel on the right for facts about the file (a `FactList`). `onMeta({width, height, duration})` reports what the file itself says.
- Esc closes it, then focus returns to the tile that opened it.
- It renders into `document.body` (`layer="portal"`), under dialogs and toasts, so a Rename dialog or an "Exported" toast shows over it. `layer="contained"` keeps it inside its parent, for previews.
- `children` replace the media, for a file that needs its password first or one that failed to load.

Props: `src`, `kind`, `name`, `meta`, `position`, `placeholder`, `peaks`, `strip`, `current`, `actions`, `info`, `onGo`, `onClose`, `onPrev`, `onNext`, `onMeta`, `onError`, `children`, `layer`, `label`, `className`.

## Window chrome

The viewer opts out of the window's drag region (`app-region: no-drag`), so its buttons work under a hidden-inset title bar. Set `--mv-lead` to the width the traffic lights need (the app uses 84px under `html[data-titlebar="inset"]`); it defaults to 12px.

# MediaViewer

One file over the whole window, the way Photos and Google Photos open a picture.

- The viewer is dark in both themes, so a picture keeps its own contrast. Every control sits in a dark translucent circle with a white icon, readable over a white sky or a black night.
- The top bar holds Close, the file's name with its size and position ("2.4 MB · 3 of 12"), Zoom out and Zoom in for images, Info, then the app's own `actions` (Export, ⋯).
- Previous and next are round buttons halfway down each side. They show on hover, and ← and → do the same.
- Images zoom with + and −, a pinch or ⌘ scroll, and a double-click; dragging pans while zoomed and 0 resets. Video and audio play in the platform's own `<video>` and `<audio>` controls.
- I or the Info button opens a 320px panel on the right for facts about the file (a `KeyValueList`).
- Esc closes it, then focus returns to the tile that opened it.
- It renders into `document.body` (`layer="portal"`), under dialogs and toasts, so a Rename dialog or an "Exported" toast shows over it. `layer="contained"` keeps it inside its parent, for previews.
- `children` replace the media, for a file that needs its password first or one that failed to load.

Props: `src`, `kind`, `name`, `meta`, `position`, `actions`, `info`, `onClose`, `onPrev`, `onNext`, `onError`, `children`, `label`, `className`.

## Window chrome

The viewer opts out of the window's drag region (`app-region: no-drag`), so its buttons work under a hidden-inset title bar. Set `--mv-lead` to the width the traffic lights need (the app uses 84px under `html[data-titlebar="inset"]`); it defaults to 16px.

# DropOverlay

What covers a pane while files are dragged over it.

- It names the result and the count: "Drop to add 14 files", with one line under it about what happens to them.
- It covers only the pane that takes the files, not the sidebar, and lets every pointer event through.
- When a drop can't work, say why instead ("This session is read-only").

Props: `icon`, `title`, `children`, `className`. Its parent needs `position: relative`.

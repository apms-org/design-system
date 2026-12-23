# MediaGrid

`MediaTile`s in rows of equal height, each picture at its own shape, the way Google Photos and Immich lay out a library.

- `rowHeight` (184px) is where a row starts. Its tiles then grow together to fill the width; the last row keeps its height. The layout is plain flexbox, so it needs no measuring and follows the window. The Vault uses 248px while it holds four files or fewer.
- `view="list"` stacks rows under column headings instead. Length and Type drop off below 640px, Added below 420px.
- `loading` draws a quiet stand-in with the shape of a library while the files load. Use it instead of a spinner.
- Arrow keys move focus to the tile next to it or in the next row, across `MediaGroup`s too. Home and End jump to the first and last.
- It is a `list`; give it a `label` that names what it holds ("Photos, This week").

Props: `view`, `rowHeight`, `loading`, `children`, `label`, `className`, `style`.

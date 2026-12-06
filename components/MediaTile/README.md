# MediaTile

One file in the Vault gallery, square, like a tile in Photos.

- A photo or a video with a thumbnail fills the tile edge to edge. Its name is not drawn on the picture; it is the tile's label and tooltip, and the viewer shows it.
- A video carries a small `play` badge in the bottom-right corner, with its length when pm knows it.
- A file without a thumbnail shows its type icon (`image`, `video`, `music`), its name and its size. Audio always looks like this.
- A file with its own password is `locked`: no thumbnail (pm keeps none), a `lock-keyhole` icon and "Password protected".
- `onSelect` adds a check circle in the top-left corner that shows on hover, as in Google Photos; a selected tile gets an `accent` ring.
- `menu` sits in the top-right corner on hover: put an ellipsis `IconButton` in a `Menu` there (Rename, Set password, Export, Delete). The tile does not clip it.
- `onContextMenu` gets the right-click; open the same actions at the pointer, as Photos does.
- `progress` (0 to 1) draws a `Progress` bar across the foot while the file uploads.
- Enter or Space opens the file. Put tiles in a `MediaGrid` for arrow-key movement.

Props: `type`, `name`, `thumb`, `locked`, `duration`, `size`, `detail`, `selected`, `onSelect`, `onOpen`, `onContextMenu`, `menu`, `progress`, `className`, `style`.
